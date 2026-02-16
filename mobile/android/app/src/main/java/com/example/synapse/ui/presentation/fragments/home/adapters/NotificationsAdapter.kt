package com.example.synapse.ui.presentation.fragments.home.adapters

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.notifications.model.Notification
import com.example.synapse.R
import com.example.synapse.R.id
import com.example.synapse.R.layout
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.textview.MaterialTextView
import javax.inject.Inject

class NotificationsAdapter @Inject constructor() : RecyclerView.Adapter<CultureViewHolder>() {
    private val items = ArrayList<Notification>()
    fun setData(list: List<Notification>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): CultureViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(layout.item_notifications_in_home, parent, false)
        return CultureViewHolder(view)
    }

    override fun onBindViewHolder(holder: CultureViewHolder, position: Int) {
        val item = items[position]
        holder.title.text = item.title
        holder.text.text = item.description
        holder.date.text = DateUtility.getTimeAgoNotification(
            holder.itemView.context,
            item.date
        )
        Glide.with(holder.itemView.context)
            .asDrawable()
            .placeholder(R.drawable.ic_placeholder)
            .load(item.icon)
            .into(holder.icon)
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

class CultureViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val title = itemview.findViewById<MaterialTextView>(id.title)
    val text = itemview.findViewById<MaterialTextView>(id.text)
    val date = itemview.findViewById<MaterialTextView>(id.date)

    val icon = itemview.findViewById<ImageView>(id.icon)
}