package com.example.synapse.ui.presentation.fragments.recognition.adapters

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.example.synapse.R
import javax.inject.Inject

class ProfilePeerBadgesAdapter @Inject constructor() : RecyclerView.Adapter<BadgesViewHolder>(){



    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): BadgesViewHolder {
        val view =
            LayoutInflater.from(parent.context).inflate(R.layout.item_badge, parent, false)
        return BadgesViewHolder(view)
    }

    override fun onBindViewHolder(holder: BadgesViewHolder, position: Int) {
        TODO("Not yet implemented")
    }

    override fun getItemCount(): Int {
        TODO("Not yet implemented")
    }

}

class BadgesViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {

}
