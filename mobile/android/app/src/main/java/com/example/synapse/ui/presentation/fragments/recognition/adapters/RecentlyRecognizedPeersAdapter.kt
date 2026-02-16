package com.example.synapse.ui.presentation.fragments.recognition

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.synapse.R
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import javax.inject.Inject

class RecentlyRecognizedPeersAdapter @Inject constructor() :
    RecyclerView.Adapter<RecognitionViewHolder>() {
    private val items = ArrayList<Peer>()
    fun setData(list: List<Peer>) {
        items.clear()
        items.addAll(list)
        notifyDataSetChanged()
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): RecognitionViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_peer_recently_recognized, parent, false)
        return RecognitionViewHolder(view)
    }

    override fun onBindViewHolder(holder: RecognitionViewHolder, position: Int) {
        val item = items[position]
        val displayName =  "${item.prenom} ${item.nom}"
        holder.peername.text = displayName

        val baseUrl = "http://192.168.1.20:42900/files/USERS/"
        val profileUrl = if (!item.profilePicture.isNullOrBlank()) {
            item.profilePicture
        } else if (!item.userId.isNullOrBlank()) {
            "$baseUrl${item.userId}.jpeg"
        } else {
            null // ou URL image par défaut
        }

        Glide.with(holder.itemView.context)
            .load(item.profilePicture)
            .placeholder(R.drawable.ic_placeholder)
            .error(R.drawable.ic_launcher_foreground)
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

class RecognitionViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val peername = itemview.findViewById<MaterialTextView>(R.id.peername2222)
    val image = itemview.findViewById<ShapeableImageView>(R.id.imageViewProfilwxc)

}