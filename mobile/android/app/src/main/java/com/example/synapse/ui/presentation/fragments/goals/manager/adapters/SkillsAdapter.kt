package com.example.synapse.ui.presentation.fragments.goals.manager.adapters

import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.goals.manager.adapters.model.Skill
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionTypesItemListener
import com.google.android.material.card.MaterialCardView
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import timber.log.Timber
import javax.inject.Inject

class SkillsAdapter @Inject constructor() : RecyclerView.Adapter<SkillsViewHolder>() {
    private val items = ArrayList<Skill>()
    private var rectypesItemListener: RecognitionTypesItemListener? = null


    fun setOnClickListener(onClickListener: RecognitionTypesItemListener) {
        this.rectypesItemListener = onClickListener
    }

    fun setData(list: List<Skill>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): SkillsViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_list_of_recognition_types, parent, false)
        return SkillsViewHolder(view)
    }

    override fun onBindViewHolder(holder: SkillsViewHolder, position: Int) {
        val item = items[position]

        holder.peername.text = item.titre

        holder.layout.setOnClickListener {
            rectypesItemListener?.clickonRecognitionType(position)
            items.forEach {
                it.isSelected = false
            }
            item.isSelected = true
            notifyDataSetChanged()
        }
        if (item.isSelected!!) {

            changeBackgroundColorSelected(holder)
        } else {
            changeBackgroundColorUnSelected(holder)
        }
        Timber.tag("item.iconPath").e(item.icon)
        if (!item.iconPath.isNullOrEmpty()) {
            Glide.with(holder.itemView.context)
                .load(item.icon)
                .into(holder.image!!)
        }

    }

    private fun changeBackgroundColorSelected(holder: SkillsViewHolder) {
        holder.layout.strokeColor = Color.parseColor("#135DDF")
        holder.layout.strokeWidth = 4
    }

    private fun changeBackgroundColorUnSelected(holder: SkillsViewHolder) {
        holder.layout.strokeColor = Color.parseColor("#FFFFFF")
        holder.layout.strokeWidth = 4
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

class SkillsViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val peername = itemview.findViewById<MaterialTextView>(R.id.peername2222)
    val image = itemview.findViewById<ShapeableImageView>(R.id.imageViewProfilwxc)
    val layout = itemview.findViewById<MaterialCardView>(R.id.card)


}
