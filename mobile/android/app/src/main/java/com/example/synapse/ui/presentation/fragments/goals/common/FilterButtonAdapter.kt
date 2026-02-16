package com.example.synapse.ui.presentation.fragments.goals.common

import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.MyGoalsFilterButtonListener
import com.google.android.material.card.MaterialCardView
import javax.inject.Inject

class FilterButtonAdapter @Inject constructor() :
    RecyclerView.Adapter<DateViewHolder>() {
    private val list = ArrayList<FilterButtonItem>()
    private var filterbuttonListener: MyGoalsFilterButtonListener? = null

    fun setOnClickListener(onClickListener: MyGoalsFilterButtonListener) {
        this.filterbuttonListener = onClickListener
    }

    fun setData(items: ArrayList<FilterButtonItem>) {
        list.clear()
        list.addAll(items)
        notifyItemInserted(0)
    }

    fun getData(): ArrayList<FilterButtonItem> {
        return list
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): DateViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_filter_button, parent, false)
        return DateViewHolder(view)
    }

    override fun onBindViewHolder(holder: DateViewHolder, position: Int) {
        val item = list[position]
        holder.textfilter.text = item.filter
        holder.card.setOnClickListener {
            filterbuttonListener?.clickonFilter(position)
            list[position].isSelected = !list[position].isSelected
            for (i in 0..2) {
                list[i].isSelected = i == position
            }
            notifyDataSetChanged()
        }
        if (list[position].isSelected) {
            holder.textfilter.setTextColor(Color.parseColor("#02B2B2"))
        } else {
            holder.textfilter.setTextColor(Color.parseColor("#757575"))
        }
    }

    override fun getItemCount(): Int {
        return list.size
    }
}

class DateViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val textfilter = itemView.findViewById<TextView>(R.id.filter)
    val card = itemView.findViewById<MaterialCardView>(R.id.card_date)
}


