package com.example.synapse.ui.presentation.fragments.leaderboard.adapters

import android.view.LayoutInflater
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.example.synapse.R
import javax.inject.Inject

class TopGenerousAdapter @Inject constructor() : RecyclerView.Adapter<TopAppreciatedViewHolder>() {
    private val items = ArrayList<Appreciation>()
    fun setData(list: List<Appreciation>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): TopAppreciatedViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_top_appreciated, parent, false)
        return TopAppreciatedViewHolder(view)
    }

    override fun onBindViewHolder(holder: TopAppreciatedViewHolder, position: Int) {
        val item = items[position]
        holder.title.text = item.nom
        holder.text.text = item.points.toString()
        holder.position.text = (position.plus(1)).toString()

    }

    fun getParcelle(position: Int) = items[position]
    override fun getItemCount(): Int {
        return items.size
    }


    fun deleteItem(index: Int) {
        if ((items.isNotEmpty()) && (index <= items.size - 1)) {
            items.removeAt(index)
            notifyDataSetChanged()
        }
    }
}

