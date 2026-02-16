package com.example.synapse.ui.presentation.fragments.recognition.adapters

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.recognition.model.dto.UserLike
import com.example.synapse.R
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView

class UserLikesAdapter constructor(val items : List<UserLike>) : RecyclerView.Adapter<UserLikesViewHolder>() {

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): UserLikesViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_recognition_likes, parent, false)
        return UserLikesViewHolder(view)
    }

    override fun onBindViewHolder(holder: UserLikesViewHolder, position: Int) {
        val like = items[position]

        holder.name.text = "${like.prenom} ${like.nom}"
        holder.date.text = ""
        if (like.urlPhotoProfile.isNullOrEmpty()){
            holder.image.setImageResource(R.drawable.ic_icon_profil)
        }else{
            Glide.with(holder.image.context)
                .load(like.urlPhotoProfile)
                .into(holder.image)
        }
    }

    override fun getItemCount(): Int {
        return items.size
    }

}

class UserLikesViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val image: ShapeableImageView = itemView.findViewById(R.id.iv_user)
    val name: MaterialTextView = itemView.findViewById(R.id.tv_user_name)
    val date: MaterialTextView = itemView.findViewById(R.id.tv_date)
}
