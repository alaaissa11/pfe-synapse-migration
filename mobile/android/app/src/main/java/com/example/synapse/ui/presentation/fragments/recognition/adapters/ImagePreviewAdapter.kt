package com.example.synapse.ui.presentation.fragments.recognition.adapters

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.appcompat.widget.AppCompatImageView
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.synapse.R

class ImagePreviewAdapter constructor(var items: List<String>) : RecyclerView.Adapter<PreviewHolder>() {

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): PreviewHolder {
        val view =
            LayoutInflater.from(parent.context).inflate(R.layout.item_image_preview, parent, false)
        return PreviewHolder(view)
    }

    override fun onBindViewHolder(holder: PreviewHolder, position: Int) {
        val item = items[position]
        Glide.with(holder.itemView.context)
            .load(item)
            .placeholder(R.drawable.ic_placeholder)
            .into(holder.imageView)

    }

    override fun getItemCount(): Int {
        return items.size
    }
}

class PreviewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val imageView: AppCompatImageView = itemView.findViewById(R.id.item_preview_img)
}
