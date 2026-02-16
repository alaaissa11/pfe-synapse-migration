package com.example.synapse.ui.presentation.fragments.goals.common

import android.graphics.Color
import android.view.LayoutInflater
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.MyTeamGoalsFilterButtonListener
import javax.inject.Inject

class FilterMyTeamGoalsButtonAdapter @Inject constructor() :
    RecyclerView.Adapter<DateViewHolder>() {
    private val list = ArrayList<FilterButtonItem>()
    private var filterbuttonListener: MyTeamGoalsFilterButtonListener? = null

    fun setOnClickListener(onClickListener: MyTeamGoalsFilterButtonListener) {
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
            filterbuttonListener?.clickonTeamGoalsFilter(position)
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

