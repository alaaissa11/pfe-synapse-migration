package com.example.synapse.ui.presentation.fragments.recognition.adapters

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.recognition.model.dto.Recepiant
import com.example.synapse.R
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import javax.inject.Inject

class OtherRecepiantsAdapter @Inject constructor() : RecyclerView.Adapter<OtherRecepiantsViewHolder>() {

    private val items = ArrayList<Recepiant>()

    fun setData(list: List<Recepiant>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): OtherRecepiantsViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_other_recepiants, parent, false)
        return OtherRecepiantsViewHolder(view)
    }

    override fun onBindViewHolder(holder: OtherRecepiantsViewHolder, position: Int) {
        val item = items[position]
        holder.name.text = "${item.prenom} ${item.nom}"
        if (!item.function.isNullOrEmpty())
            holder.function.text = item.function
        if (!item.urlPhotoProfile.isNullOrEmpty()){
            Glide.with(holder.image.context)
                .load(item.urlPhotoProfile)
                .into(holder.image)
        }else{
            holder.image.setImageResource(R.drawable.ic_icon_profil)
        }
    }

    override fun getItemCount(): Int {
        return items.size
    }
}

class OtherRecepiantsViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val image = itemView.findViewById<ShapeableImageView>(R.id.imageViewProfilazer)
    val name = itemView.findViewById<MaterialTextView>(R.id.peername)
    val function = itemView.findViewById<MaterialTextView>(R.id.function)
}
