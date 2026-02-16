package com.example.synapse.ui.presentation.fragments.recognition.adapters

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.appcompat.widget.AppCompatImageButton
import androidx.appcompat.widget.AppCompatImageView
import androidx.appcompat.widget.AppCompatTextView
import androidx.recyclerview.widget.RecyclerView
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.recognition.listeners.FileItemListener
import javax.inject.Inject

class UploadedFilesAdapter @Inject constructor() : RecyclerView.Adapter<FilesViewHolder>() {

    private val items = ArrayList<String>()
    private var fileItemListener: FileItemListener? = null

    fun setOnClickListener(onClickListener: FileItemListener){
        this.fileItemListener = onClickListener
    }

    fun setData(list: List<String>){
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): FilesViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_file_upload, parent, false)
        return FilesViewHolder(view)
    }

    override fun onBindViewHolder(holder: FilesViewHolder, position: Int) {
        val item = items[position]

        holder.fileNam.text = item

        holder.deleteFile.setOnClickListener {
            fileItemListener?.clickOnFile(position, item)
        }
    }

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


class FilesViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {

    val fileNam: AppCompatTextView = itemview.findViewById(R.id.tv_file_name)
    val deleteFile: AppCompatImageView= itemview.findViewById(R.id.iv_delete_file)
}
