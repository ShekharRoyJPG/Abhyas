package com.shekhar.abhyas.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.view.View
import android.widget.RemoteViews
import com.shekhar.abhyas.MainActivity
import com.shekhar.abhyas.R
import es.antonborri.home_widget.HomeWidgetBackgroundIntent
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONObject

object AbhyasWidgetHelper {
    fun readSnapshot(widgetData: SharedPreferences): JSONObject? {
        val raw = widgetData.getString("abhyas_widget_snapshot", null) ?: return null
        return try {
            JSONObject(raw)
        } catch (_: Exception) {
            null
        }
    }

    fun applyBackground(views: RemoteViews, snap: JSONObject?) {
        val transparent = snap?.optBoolean("transparentBg", false) == true
        views.setInt(
            R.id.widget_root,
            "setBackgroundResource",
            if (transparent) R.drawable.abhyas_widget_bg_transparent else R.drawable.abhyas_widget_bg
        )
    }

    fun launchAppIntent(context: Context, uri: String? = null) =
        HomeWidgetLaunchIntent.getActivity(
            context,
            MainActivity::class.java,
            uri?.let { Uri.parse(it) }
        )
}

class AbhyasTodayRingWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val done = snap?.optInt("doneCount", 0) ?: 0
        val total = snap?.optInt("totalCount", 0) ?: 0
        val streak = snap?.optInt("bestStreak", 0) ?: 0
        val date = snap?.optString("dateKey", "Today") ?: "Today"
        val pct = if (total > 0) (done * 100) / total else 0

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_today_ring)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(R.id.tv_date, date)
            views.setTextViewText(R.id.tv_progress, "$done/$total")
            views.setProgressBar(R.id.pb_today, 100, pct, false)
            views.setTextViewText(R.id.tv_streak, "Best streak: ${streak}d")
            views.setOnClickPendingIntent(
                R.id.widget_root,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://today")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

class AbhyasTodayListWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val done = snap?.optInt("doneCount", 0) ?: 0
        val total = snap?.optInt("totalCount", 0) ?: 0
        val pct = if (total > 0) (done * 100) / total else 0
        val items = snap?.optJSONArray("todayItems")

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_today_list)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(R.id.tv_count, "$done/$total")
            views.setProgressBar(R.id.pb_list, 100, pct, false)

            val slots = listOf(R.id.tv_item_1, R.id.tv_item_2, R.id.tv_item_3)
            if (items == null || items.length() == 0) {
                views.setTextViewText(
                    R.id.tv_item_1,
                    if (total > 0) "All done for today" else "No habits yet, tap to add"
                )
                views.setViewVisibility(R.id.tv_item_1, View.VISIBLE)
                views.setViewVisibility(R.id.tv_item_2, View.GONE)
                views.setViewVisibility(R.id.tv_item_3, View.GONE)
            } else {
                for (i in slots.indices) {
                    if (i < items.length()) {
                        val obj = items.getJSONObject(i)
                        val habitId = obj.optString("id")
                        val name = obj.optString("name")
                        val isNumeric = obj.optBoolean("isNumeric", false)
                        val label = if (isNumeric) {
                            val valNum = obj.optDouble("value", 0.0).toInt()
                            val tgtNum = obj.optDouble("target", 1.0).toInt()
                            "+1  $name ($valNum/$tgtNum)"
                        } else {
                            "○  $name"
                        }
                        views.setTextViewText(slots[i], label)
                        views.setViewVisibility(slots[i], View.VISIBLE)
                        val action = if (isNumeric) "increment" else "complete"
                        views.setOnClickPendingIntent(
                            slots[i],
                            HomeWidgetBackgroundIntent.getBroadcast(
                                context,
                                Uri.parse("abhyas://widget?action=$action&habitId=$habitId")
                            )
                        )
                    } else {
                        views.setViewVisibility(slots[i], View.GONE)
                    }
                }
            }
            views.setOnClickPendingIntent(
                R.id.tv_header,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://today")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

class AbhyasStreakWeekWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val obj = snap?.optJSONObject("streakWeek")
        val title = obj?.optString("habitName", "Streak Week") ?: "Streak Week"
        val streak = obj?.optInt("streak", 0) ?: 0
        val dotsArr = obj?.optJSONArray("dots")
        val dots = buildString {
            if (dotsArr != null) {
                for (i in 0 until dotsArr.length()) {
                    append(
                        when (dotsArr.optString(i)) {
                            "done" -> "● "
                            "today" -> "◉ "
                            "rest" -> "◐ "
                            else -> "○ "
                        }
                    )
                }
            }
        }.trim().ifEmpty { "○ ○ ○ ○ ○ ○ ○" }

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_streak_week)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(R.id.tv_title, title)
            views.setTextViewText(R.id.tv_streak_big, "$streak days")
            views.setTextViewText(R.id.tv_dots, dots)
            views.setOnClickPendingIntent(
                R.id.widget_root,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://stats")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

class AbhyasHeatmapWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val obj = snap?.optJSONObject("heatmap")
        val title = obj?.optString("habitName", "14-Week Heatmap") ?: "14-Week Heatmap"
        val streak = obj?.optInt("streak", 0) ?: 0
        val pct = obj?.optInt("completionPct", 0) ?: 0
        val cells = obj?.optJSONArray("cells")
        val gridStr = buildString {
            if (cells != null) {
                val start = maxOf(0, cells.length() - 28)
                for (i in start until cells.length()) {
                    append(
                        when (cells.optInt(i, 0)) {
                            3 -> "█"
                            2 -> "▓"
                            1 -> "▒"
                            else -> "░"
                        }
                    )
                }
            }
        }.ifEmpty { "░░░░░░░░░░░░░░" }

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_heatmap)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(R.id.tv_title, title)
            views.setTextViewText(R.id.tv_stats, "$pct% · ${streak}d streak")
            views.setTextViewText(R.id.tv_grid, gridStr)
            views.setOnClickPendingIntent(
                R.id.widget_root,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://stats")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

class AbhyasWeeklyBarsWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val obj = snap?.optJSONObject("weeklyBars")
        val avgPct = obj?.optInt("avgPct", 0) ?: 0
        val values = obj?.optJSONArray("values")
        val bars = buildString {
            val glyphs = listOf("▁", "▂", "▃", "▄", "▅", "▆", "▇", "█")
            if (values != null) {
                for (i in 0 until values.length()) {
                    val v = values.optInt(i, 0).coerceIn(0, 100)
                    val idx = ((v / 100.0) * (glyphs.size - 1)).toInt()
                    append(glyphs[idx]).append(' ')
                }
            }
        }.trim().ifEmpty { "▁ ▁ ▁ ▁ ▁ ▁ ▁" }

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_weekly_bars)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(R.id.tv_pct, "$avgPct%")
            views.setTextViewText(R.id.tv_bars, bars)
            views.setOnClickPendingIntent(
                R.id.widget_root,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://stats")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

class AbhyasOneTapWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val obj = snap?.optJSONObject("oneTap")
        val habitId = obj?.optString("id", "") ?: ""
        val name = obj?.optString("name", "Habit") ?: "Habit"
        val isDone = obj?.optBoolean("isDone", false) == true

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_one_tap)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(R.id.tv_check, if (isDone) "✓" else "○")
            views.setTextViewText(R.id.tv_name, name)
            if (habitId.isNotEmpty()) {
                views.setOnClickPendingIntent(
                    R.id.widget_root,
                    HomeWidgetBackgroundIntent.getBroadcast(
                        context,
                        Uri.parse("abhyas://widget?action=toggle&habitId=$habitId")
                    )
                )
            } else {
                views.setOnClickPendingIntent(
                    R.id.widget_root,
                    AbhyasWidgetHelper.launchAppIntent(context, "abhyas://today")
                )
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

class AbhyasQuickAddWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_quick_add)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setOnClickPendingIntent(
                R.id.widget_root,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://new_habit")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

class AbhyasTimerWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val obj = snap?.optJSONObject("timer")
        val name = obj?.optString("name", "Focus Timer") ?: "Focus Timer"
        val sec = obj?.optInt("targetSeconds", 1500) ?: 1500
        val mm = (sec / 60).toString().padLeft(2, '0')
        val ss = (sec % 60).toString().padLeft(2, '0')

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_timer)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(R.id.tv_name, name)
            views.setTextViewText(R.id.tv_time, "$mm:$ss")
            views.setOnClickPendingIntent(
                R.id.widget_root,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://today")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }

    private fun String.padLeft(length: Int, padChar: Char): String =
        if (this.length >= length) this else padChar.toString().repeat(length - this.length) + this
}

class AbhyasNextReminderWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val obj = snap?.optJSONObject("nextReminder")
        val time = obj?.optString("time", "None") ?: "None"
        val rel = obj?.optString("relative", "") ?: ""
        val title = obj?.optString("title", "No upcoming reminder") ?: "No upcoming reminder"

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_next_reminder)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(
                R.id.tv_time,
                if (rel.isNotEmpty()) "$time · $rel" else time
            )
            views.setTextViewText(R.id.tv_habit, title)
            views.setOnClickPendingIntent(
                R.id.widget_root,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://today")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

class AbhyasGoalCountdownWidget : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val snap = AbhyasWidgetHelper.readSnapshot(widgetData)
        val obj = snap?.optJSONObject("goalCountdown")
        val title = obj?.optString("title", "Goal") ?: "Goal"
        val days = obj?.optInt("daysLeft", 0) ?: 0
        val date = obj?.optString("date", "") ?: ""

        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.abhyas_widget_goal_countdown)
            AbhyasWidgetHelper.applyBackground(views, snap)
            views.setTextViewText(R.id.tv_title, title)
            views.setTextViewText(R.id.tv_days, "$days days")
            views.setTextViewText(R.id.tv_date, date)
            views.setOnClickPendingIntent(
                R.id.widget_root,
                AbhyasWidgetHelper.launchAppIntent(context, "abhyas://stats")
            )
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}
