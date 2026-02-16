package com.example.synapse.ui.presentation.utils

import android.content.Context
import com.example.synapse.R
import timber.log.Timber
import java.text.DateFormat
import java.text.SimpleDateFormat
import java.util.*

object DateUtility {
    private const val SECOND_MILLIS = 1000L
    private const val MINUTE_MILLIS = 60 * SECOND_MILLIS
    private const val HOUR_MILLIS = 60 * MINUTE_MILLIS
    private const val DAY_MILLIS = 24 * HOUR_MILLIS
    private const val WEEK_MILLIS = 7 * DAY_MILLIS
    private const val MONTH_MILLIS = 30 * DAY_MILLIS
    private const val THREE_MONTHS_MILLIS = 3 * MONTH_MILLIS
    private const val DATE_THRESHOLD = 1000000000000L

    private const val DATE_FORMAT_RECOGNITION = "yyyy-MM-dd' 'HH:mm:ss"
    private const val DATE_FORMAT_NOTIFICATION = "yyyy-MM-dd'T'HH:mm:ss"
    private const val UTC_TIMEZONE = "UTC"

    fun getFormattedDateRecognition(date: String): Long {
        return try {
            val format = SimpleDateFormat(DATE_FORMAT_RECOGNITION, Locale.getDefault())
            val parsedDate = format.parse(date)
            Timber.tag("dateRec").e(parsedDate?.toString() ?: "Parsed date is null")
            val calendar = Calendar.getInstance()
            calendar.time = parsedDate ?: Date(0)
            calendar.timeInMillis
        } catch (e: Exception) {
            Timber.e(e, "Error parsing date recognition")
            0L
        }
    }

    fun getFormattedDateNotification(date: String): Long {
        return try {
            val format = SimpleDateFormat(DATE_FORMAT_NOTIFICATION, Locale.getDefault())
            val parsedDate = format.parse(date)
            val calendar = Calendar.getInstance()
            calendar.time = parsedDate ?: Date(0)
            calendar.timeInMillis
        } catch (e: Exception) {
            Timber.e(e, "Error parsing date notification")
            0L
        }
    }

    fun hasBeenAweek(date: String): Boolean {
        val time = getFormattedDateNotification(date)
        val now = getCurrentUtcTimeMillis()

        if (time > now || time <= 0) return false

        return now - time <= WEEK_MILLIS
    }

    fun hasBeenAmonth(date: String): Boolean {
        val time = getFormattedDateNotification(date)
        val now = getCurrentUtcTimeMillis()

        if (time > now || time <= 0) return false

        return now - time <= MONTH_MILLIS
    }

    fun hasBeen3Months(date: String): Boolean {
        val time = getFormattedDateNotification(date)
        val now = getCurrentUtcTimeMillis()

        if (time > now || time <= 0) return false

        return now - time <= THREE_MONTHS_MILLIS
    }

    fun getDateTodayAtMidnight(): Long {
        val calendar = Calendar.getInstance()
        calendar.apply {
            set(Calendar.MILLISECOND, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.HOUR_OF_DAY, 0)
        }
        return calendar.timeInMillis
    }

    fun getDateAfterOneDay(date: Long): Long {
        val calendar = Calendar.getInstance()
        calendar.timeInMillis = date
        calendar.add(Calendar.DATE, 1)
        return calendar.timeInMillis
    }

    fun getTodaysDate(): String {
        val calendar = Calendar.getInstance()
        val day = calendar.get(Calendar.DAY_OF_MONTH).toString()
        val month = (calendar.get(Calendar.MONTH) + 1).toString()
        val year = calendar.get(Calendar.YEAR).toString()
        return "$day-$month-$year"
    }

    fun getTimeAgoNotification(context: Context, date: String?): String? {
        date ?: return ""

        val time = getFormattedDateNotification(date)
        if (time < DATE_THRESHOLD) return ""

        val now = localToUTC(Calendar.getInstance(TimeZone.getTimeZone(UTC_TIMEZONE)).timeInMillis)

        if (time > now || time <= 0) return null

        val diff = now - time
        return getTimeAgoString(context, diff)
    }

    fun getTimeLeftNotification(context: Context, date: String?): String? {
        date ?: return ""

        val time = getFormattedDateNotification(date)
        if (time < DATE_THRESHOLD) return ""

        val now = Calendar.getInstance(TimeZone.getTimeZone(UTC_TIMEZONE)).timeInMillis

        if (time < now || time <= 0) return null

        val diff = time - now
        return getTimeLeftString(context, diff)
    }

    fun getTimeAgoRecognition(context: Context, dateString: String?): String? {
        dateString ?: return ""

        val time = getFormattedDateRecognition(dateString)
        if (time < DATE_THRESHOLD) return ""

        val now = localToUTC(Calendar.getInstance(TimeZone.getTimeZone(UTC_TIMEZONE)).timeInMillis)

        if (time > now || time <= 0) return null

        val diff = now - time
        return getTimeAgoString(context, diff)
    }

    private fun getCurrentUtcTimeMillis(): Long {
        val timeZone = TimeZone.getTimeZone(UTC_TIMEZONE)
        return Calendar.getInstance(timeZone).timeInMillis
    }

    private fun getTimeAgoString(context: Context, diff: Long): String {
        return when {
            diff < MINUTE_MILLIS -> context.getString(R.string.time_now)
            diff < 2 * MINUTE_MILLIS -> context.getString(R.string.time_one_minute_ago)
            diff < 50 * MINUTE_MILLIS -> context.getString(R.string.time_n_minutes_ago, diff / MINUTE_MILLIS)
            diff < 90 * MINUTE_MILLIS -> context.getString(R.string.time_one_hour_ago)
            diff < 24 * HOUR_MILLIS -> context.getString(R.string.time_n_hours_ago, diff / HOUR_MILLIS)
            diff < 48 * HOUR_MILLIS -> context.getString(R.string.time_yesterday)
            else -> context.getString(R.string.time_days_ago, diff / DAY_MILLIS)
        }
    }

    private fun getTimeLeftString(context: Context, diff: Long): String {
        return when {
            diff < MINUTE_MILLIS -> context.getString(R.string.time_now)
            diff < 2 * MINUTE_MILLIS -> context.getString(R.string.time_one_minute_left)
            diff < 50 * MINUTE_MILLIS -> context.getString(R.string.time_n_minutes_left, diff / MINUTE_MILLIS)
            diff < 90 * MINUTE_MILLIS -> context.getString(R.string.time_one_hour_left)
            diff < 24 * HOUR_MILLIS -> context.getString(R.string.time_n_hours_left, diff / HOUR_MILLIS)
            diff < 48 * HOUR_MILLIS -> context.getString(R.string.time_yesterday)
            else -> context.getString(R.string.time_days_left, diff / DAY_MILLIS)
        }
    }

    fun getDateFromDatePicker(day: Int, month: Int, year: Int): String {
        val formattedDay = if (day < 10) "0$day" else "$day"
        val formattedMonth = if (month + 1 < 10) "0${month + 1}" else "${month + 1}"

        return "$year-$formattedMonth-$formattedDay"
    }

    fun formatMonth(month: Int): String {
        return if (month + 1 < 10) {
            "0${month + 1}"
        } else {
            "${month + 1}"
        }
    }

    fun getDateOfToday(): String {
        val calendar = Calendar.getInstance()
        val day = calendar.get(Calendar.DAY_OF_MONTH).toString()
        val month = (calendar.get(Calendar.MONTH) + 1).toString()
        val year = calendar.get(Calendar.YEAR).toString()
        return "$day-$month-$year"
    }

    fun getStartMuteDate(): String {
        val c = Calendar.getInstance().time
        val df = SimpleDateFormat(DATE_FORMAT_NOTIFICATION, Locale.getDefault())
        return df.format(c)
    }

    fun getEndMuteDate(hours: Int): String {
        val format = SimpleDateFormat(DATE_FORMAT_NOTIFICATION, Locale.getDefault())
        val d = format.parse(getStartMuteDate()) ?: return ""

        val updatedTime = when (hours) {
            0 -> d.time + HOUR_MILLIS
            1 -> d.time + 3 * HOUR_MILLIS
            2 -> d.time + DAY_MILLIS
            else -> return "Until reactivation"
        }

        d.time = updatedTime
        return format.format(d)
    }
    fun getDateFromString(date: String): Long {
        val format: DateFormat = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.getDefault())
        return format.parse(date)?.time ?: 0L
    }

    fun getCurrentYear(): Int {
        val c = Calendar.getInstance()
        return c[Calendar.YEAR]
    }

    fun getCurrentMonthNumber(): Int {
        val c = Calendar.getInstance()
        return c[Calendar.MONTH] + 1
    }

    fun localToUTC(time: Long): Long {
        return try {
            val localDate = Date(time)
            val dateFormat = SimpleDateFormat("yyyy.MM.dd HH:mm:ss")
            dateFormat.timeZone = TimeZone.getTimeZone("UTC")
            val utcString = dateFormat.format(localDate)
            val utcDate = dateFormat.parse(utcString)
            utcDate?.time ?: time
        } catch (e: Exception) {
            e.printStackTrace()
            time
        }
    }

}
