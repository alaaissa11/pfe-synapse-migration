package com.example.synapse.ui.presentation.fragments.recognition

import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.recognition.adapters.GetTypeRecognitionItemExtended
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionTypesItemListener
import com.google.android.material.card.MaterialCardView
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import timber.log.Timber
import javax.inject.Inject

class TypesRecognitionAdapter @Inject constructor() : RecyclerView.Adapter<TypesViewHolder>() {
    private val items = ArrayList<GetTypeRecognitionItemExtended>()
    private var rectypesItemListener: RecognitionTypesItemListener? = null


    fun setOnClickListener(onClickListener: RecognitionTypesItemListener) {
        this.rectypesItemListener = onClickListener
    }

    fun setData(list: List<GetTypeRecognitionItemExtended>) {
        items.clear()
        items.addAll(list)
        notifyDataSetChanged()

    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): TypesViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_list_of_recognition_types, parent, false)
        return TypesViewHolder(view)
    }

    override fun onBindViewHolder(holder: TypesViewHolder, position: Int) {
        val item = items[position]
        holder.peername.text = item.libelle
        Timber.tag("url").e(item.url)

        Glide.with(holder.itemView.context)
            .asDrawable()
            .placeholder(R.drawable.ic_placeholder)
            .load(item.url)
            .into(holder.image)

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

    }

    fun changeBackgroundColorSelected(holder: TypesViewHolder) {
        holder.layout.strokeColor = Color.parseColor("#135DDF")
        holder.layout.strokeWidth = 4
    }

    fun changeBackgroundColorUnSelected(holder: TypesViewHolder) {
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

class TypesViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val peername = itemview.findViewById<MaterialTextView>(R.id.peername2222)
    val image = itemview.findViewById<ShapeableImageView>(R.id.imageViewProfilwxc)
    val layout = itemview.findViewById<MaterialCardView>(R.id.card)


}
