package com.example.synapse.ui.presentation.fragments.goals.collaborateur.adapters

import android.content.Context
import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.constraintlayout.widget.ConstraintLayout
import androidx.recyclerview.widget.RecyclerView
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.TasksItemListener
import com.google.android.material.button.MaterialButton
import com.google.android.material.card.MaterialCardView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject

class TasksAdapter @Inject constructor(@ActivityContext val context : Context) :
    RecyclerView.Adapter<TasksViewHolder>() {
    private val list = ArrayList<TasksItem>()
    private var isClosed : Boolean = false
    private var taskitemListener: TasksItemListener? = null

    fun setOnClickListener(onClickListener: TasksItemListener) {
        this.taskitemListener = onClickListener
    }

    fun setData(items: ArrayList<TasksItem>, closed: Boolean) {
        list.clear()
        list.addAll(items)
        isClosed = closed
        notifyItemInserted(0)
    }

    fun getData(): ArrayList<TasksItem> {
        return list
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): TasksViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.items_tasks_for_goals, parent, false)
        return TasksViewHolder(view)
    }

    override fun onBindViewHolder(holder: TasksViewHolder, position: Int) {
        val item = list[position]
        holder.textfilter.text = item.description
        if (item.done != true) {
            setColorsForUnSelectedState(holder)
            holder.boutondone.setOnClickListener {
                if (!isClosed){
                    taskitemListener?.clickonTask(position)
                    list[position].isSelected = !list[position].isSelected
                    notifyDataSetChanged()
                }

            }
            if (list[position].isSelected) {
                setColorsForSelectedState(holder)
            } else {
                setColorsForUnSelectedState(holder)
            }
        }else {
            setColorsForSelectedState(holder)
        }

    }

    private fun setColorsForSelectedState(holder: TasksViewHolder) {
        holder.textfilter.setTextColor(Color.parseColor("#FFFFFF"))
        holder.background.setBackgroundColor(Color.parseColor("#8041C5C5"))
        holder.boutondone.setBackgroundColor(Color.parseColor("#FFFFFF"))
        holder.boutondone.setTextColor(Color.parseColor("#8041C5C5"))
        holder.boutondone.text = context.getString(R.string.cancel)

    }

    private fun setColorsForUnSelectedState(holder: TasksViewHolder) {
        holder.textfilter.setTextColor(Color.parseColor("#BDBDBD"))
        holder.background.setBackgroundColor(Color.parseColor("#FFFFFF"))
        holder.boutondone.setBackgroundColor(Color.parseColor("#135DDF"))
        holder.boutondone.setTextColor(Color.parseColor("#FFFFFF"))
        holder.boutondone.text = context.getString(R.string.done)

    }

    override fun getItemCount(): Int {
        return list.size
    }
}

class TasksViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val textfilter = itemView.findViewById<TextView>(R.id.textDescription)
    val background = itemView.findViewById<ConstraintLayout>(R.id.card_task_constraint)
    val boutondone = itemView.findViewById<MaterialButton>(R.id.bouton_done)

    val card = itemView.findViewById<MaterialCardView>(R.id.card_task)
}

data class TasksItem(
    var isSelected: Boolean,
    val description: String?,
    val done: Boolean?,
    val id: String?,
    val points: String?
)

