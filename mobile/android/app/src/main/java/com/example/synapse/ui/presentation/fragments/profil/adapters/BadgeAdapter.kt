package com.example.synapse.ui.presentation.fragments.profil.adapters

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.user.authentification.dto.Badge
import com.example.synapse.R
import com.google.android.material.imageview.ShapeableImageView
import javax.inject.Inject

class BadgeAdapter @Inject constructor() : RecyclerView.Adapter<ObjectivesViewHolder>() {
    private val items = ArrayList<Badge>()


    fun setData(list: List<Badge>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }


    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ObjectivesViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_badge, parent, false)
        return ObjectivesViewHolder(view)
    }

    override fun onBindViewHolder(holder: ObjectivesViewHolder, position: Int) {
        val item = items[position]
        Glide.with(holder.itemView.context)
            .load(item.icon)
            .into(holder.image)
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

class ObjectivesViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val image = itemview.findViewById<ShapeableImageView>(R.id.imageViewbadge)


}
