package com.example.synapse.ui.presentation.fragments.goals.manager.adapters

import android.content.Context
import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.constraintlayout.widget.ConstraintLayout
import androidx.recyclerview.widget.RecyclerView
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.goals.collaborateur.adapters.TasksItem
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.TasksItemListener
import com.google.android.material.button.MaterialButton
import com.google.android.material.card.MaterialCardView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject

class TasksForSeatAGoalAdapter @Inject constructor(@ActivityContext var context: Context) :
    RecyclerView.Adapter<TasksForSetAGoalViewHolder>() {
    private val list = ArrayList<TasksItem>()
    private var taskitemListener: TasksItemListener? = null

    fun setOnClickListener(onClickListener: TasksItemListener) {
        this.taskitemListener = onClickListener
    }

    fun setData(items: ArrayList<TasksItem>) {
        list.clear()
        list.addAll(items)
        notifyItemInserted(0)
    }

    fun getData(): ArrayList<TasksItem> {
        return list
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): TasksForSetAGoalViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_tasks_for_goals_manager, parent, false)
        return TasksForSetAGoalViewHolder(view)
    }

    override fun onBindViewHolder(holder: TasksForSetAGoalViewHolder, position: Int) {
        val item = list[position]
        holder.textfilter.text = item.description
        if (item.done!!) {
            setColorsForSelectedState(holder)
        } else {
            setColorsForUnSelectedState(holder)
        }
        holder.boutondone.setOnClickListener {
            taskitemListener?.clickonTask(position)

            list[position].isSelected = !list[position].isSelected
            notifyDataSetChanged()
        }
        if (list[position].isSelected) {
            setColorsForSelectedState(holder)
        } else {
            setColorsForUnSelectedState(holder)
        }
    }

    private fun setColorsForSelectedState(holder: TasksForSetAGoalViewHolder) {
        holder.textfilter.setTextColor(Color.parseColor("#FFFFFF"))
        holder.background.setBackgroundColor(Color.parseColor("#8041C5C5"))
        holder.boutondone.setBackgroundColor(Color.parseColor("#FFFFFF"))
        holder.boutondone.setTextColor(Color.parseColor("#8041C5C5"))
        holder.boutondone.text = context.getString(R.string.cancel)
    }

    private fun setColorsForUnSelectedState(holder: TasksForSetAGoalViewHolder) {
        holder.textfilter.setTextColor(Color.parseColor("#BDBDBD"))
        holder.background.setBackgroundColor(Color.parseColor("#FFFFFF"))
        holder.boutondone.setBackgroundColor(Color.parseColor("#135DDF"))
        holder.boutondone.setTextColor(Color.parseColor("#FFFFFF"))
        holder.boutondone.text = context.getString(R.string.add)

    }

    override fun getItemCount(): Int {
        return list.size
    }
}

class TasksForSetAGoalViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val textfilter = itemView.findViewById<TextView>(R.id.textDescription)
    val background = itemView.findViewById<ConstraintLayout>(R.id.card_task_constraint)
    val boutondone = itemView.findViewById<MaterialButton>(R.id.bouton_done)

    val card = itemView.findViewById<MaterialCardView>(R.id.card_task)
}
