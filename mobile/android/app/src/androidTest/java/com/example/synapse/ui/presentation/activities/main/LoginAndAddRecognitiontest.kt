package com.example.synapse.ui.presentation.activities.main

import android.view.View
import android.view.ViewGroup
import androidx.test.espresso.Espresso.onView
import androidx.test.espresso.action.ViewActions.*
import androidx.test.espresso.assertion.ViewAssertions.matches
import androidx.test.espresso.matcher.ViewMatchers.*
import androidx.test.ext.junit.rules.ActivityScenarioRule
import androidx.test.ext.junit.runners.AndroidJUnit4
import androidx.test.filters.LargeTest
import com.example.synapse.R
import org.hamcrest.Description
import org.hamcrest.Matcher
import org.hamcrest.Matchers.`is`
import org.hamcrest.Matchers.allOf
import org.hamcrest.TypeSafeMatcher
import org.hamcrest.core.IsInstanceOf
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith

@LargeTest
@RunWith(AndroidJUnit4::class)
class LoginAndAddRecognitiontest {
    @Rule
    @JvmField
    var mActivityScenarioRule = ActivityScenarioRule(MainActivity::class.java)

    @Test
    fun loginAndAddRecognitiontest() {
        val textInputEditText = onView(
            allOf(
                withId(R.id.editTextmail),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText.perform(click())
        val textInputEditText2 = onView(
            allOf(
                withId(R.id.editTextmail),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText2.perform(replaceText("marouene.khadhraoui@gmai.com"), closeSoftKeyboard())
        val editText = onView(
            allOf(
                withId(R.id.editTextmail), withText("marouene.khadhraoui@gmai.com"),
                withParent(withParent(withId(R.id.textInputLayout))),
                isDisplayed()
            )
        )
        editText.check(matches(withText("marouene.khadhraoui@gmai.com")))
        val textInputEditText3 = onView(
            allOf(
                withId(R.id.editTextmail), withText("marouene.khadhraoui@gmai.com"),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText3.perform(pressImeActionButton())
        val textInputEditText4 = onView(
            allOf(
                withId(R.id.editTextpassword),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout22),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText4.perform(replaceText("12345678"), closeSoftKeyboard())

        val textInputEditText5 = onView(
            allOf(
                withId(R.id.editTextpassword), withText("12345678"),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout22),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText5.perform(pressImeActionButton())

        val materialButton = onView(
            allOf(
                withId(R.id.bouton_singn_in), withText("Sign in"),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.nav_host_fragment),
                        0
                    ),
                    9
                ),
                isDisplayed()
            )
        )
        materialButton.perform(click())

        val view = onView(
            allOf(
                withId(android.R.id.navigationBarBackground),
                withParent(IsInstanceOf.instanceOf(android.widget.FrameLayout::class.java)),
                isDisplayed()
            )
        )
        view.check(matches(isDisplayed()))

        val materialButton2 = onView(
            allOf(
                withId(R.id.see_all_notif), withText("See all"),
                childAtPosition(
                    childAtPosition(
                        withClassName(`is`("android.widget.LinearLayout")),
                        0
                    ),
                    5
                ),
                isDisplayed()
            )
        )
        materialButton2.perform(click())

        val recyclerView = onView(
            allOf(
                withId(R.id.recyclerView_notifications),
                withParent(withParent(withId(R.id.nav_host_fragment))),
                isDisplayed()
            )
        )
        recyclerView.check(matches(isDisplayed()))

        val appCompatImageButton = onView(
            allOf(
                withId(R.id.boutonBack),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.nav_host_fragment),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        appCompatImageButton.perform(click())

        val materialButton3 = onView(
            allOf(
                withId(R.id.see_all_rec), withText("See all"),
                childAtPosition(
                    childAtPosition(
                        withClassName(`is`("android.widget.LinearLayout")),
                        0
                    ),
                    8
                ),
                isDisplayed()
            )
        )
        materialButton3.perform(click())

        val materialCardView = onView(
            allOf(
                withId(R.id.card_irrigation222),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.recyclerView_recognitions),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        materialCardView.perform(click())

        val recyclerView2 = onView(
            allOf(
                withId(R.id.recyclerView_recognitions),
                withParent(withParent(withId(R.id.nav_host_fragment))),
                isDisplayed()
            )
        )
        recyclerView2.check(matches(isDisplayed()))

        val bottomNavigationItemView = onView(
            allOf(
                withId(R.id.homeFragment), withContentDescription("Home"),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.nav_view),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        bottomNavigationItemView.perform(click())

        val materialButton4 = onView(
            allOf(
                withId(R.id.bouton_add_recognition), withText("Add recognition"),
                childAtPosition(
                    childAtPosition(
                        withClassName(`is`("android.widget.LinearLayout")),
                        0
                    ),
                    10
                ),
                isDisplayed()
            )
        )
        materialButton4.perform(click())

        val recyclerView3 = onView(
            allOf(
                withId(R.id.recyclerView_recent_peers),
                withParent(withParent(IsInstanceOf.instanceOf(android.widget.LinearLayout::class.java))),
                isDisplayed()
            )
        )
        recyclerView3.check(matches(isDisplayed()))

        val recyclerView4 = onView(
            allOf(
                withId(R.id.recyclerView_peers),
                withParent(withParent(IsInstanceOf.instanceOf(android.widget.LinearLayout::class.java))),
                isDisplayed()
            )
        )
        recyclerView4.check(matches(isDisplayed()))

        val recyclerView5 = onView(
            allOf(
                withId(R.id.recyclerView_peers),
                withParent(withParent(IsInstanceOf.instanceOf(android.widget.LinearLayout::class.java))),
                isDisplayed()
            )
        )
        recyclerView5.check(matches(isDisplayed()))

        val textInputEditText6 = onView(
            allOf(
                withId(R.id.editTextSearch),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText6.perform(replaceText("ala"), closeSoftKeyboard())

        val textView = onView(
            allOf(
                withId(R.id.peername2222), withText("Ala"),
                withParent(
                    allOf(
                        withId(R.id.card_irrigation_constraint),
                        withParent(withId(R.id.card_irrigation222))
                    )
                ),
                isDisplayed()
            )
        )
        textView.check(matches(withText("Ala")))

        val textView2 = onView(
            allOf(
                withId(R.id.peername2222), withText("Ala"),
                withParent(
                    allOf(
                        withId(R.id.card_irrigation_constraint),
                        withParent(withId(R.id.card_irrigation222))
                    )
                ),
                isDisplayed()
            )
        )
        textView2.check(matches(withText("Farah")))

        val textInputEditText7 = onView(
            allOf(
                withId(R.id.editTextSearch), withText("ala"),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText7.perform(click())

        val textInputEditText8 = onView(
            allOf(
                withId(R.id.editTextSearch), withText("ala"),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText8.perform(replaceText("fara"))

        val textInputEditText9 = onView(
            allOf(
                withId(R.id.editTextSearch), withText("fara"),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.textInputLayout),
                        0
                    ),
                    0
                ),
                isDisplayed()
            )
        )
        textInputEditText9.perform(closeSoftKeyboard())

        val materialButton5 = onView(
            allOf(
                withId(R.id.bouton_submit), withText("Continue"),
                childAtPosition(
                    childAtPosition(
                        withClassName(`is`("android.widget.LinearLayout")),
                        0
                    ),
                    8
                ),
                isDisplayed()
            )
        )
        materialButton5.perform(click())

        val frameLayout = onView(
            allOf(IsInstanceOf.instanceOf(android.widget.FrameLayout::class.java), isDisplayed())
        )
        frameLayout.check(matches(isDisplayed()))

        val recyclerView6 = onView(
            allOf(
                withId(R.id.recyclerView_types),
                withParent(withParent(IsInstanceOf.instanceOf(android.widget.LinearLayout::class.java))),
                isDisplayed()
            )
        )
        recyclerView6.check(matches(isDisplayed()))

        val switchMaterial = onView(
            allOf(
                withId(R.id.switchisInvisible),
                childAtPosition(
                    childAtPosition(
                        withClassName(`is`("android.widget.LinearLayout")),
                        0
                    ),
                    11
                ),
                isDisplayed()
            )
        )
        switchMaterial.perform(click())

        val switchMaterial2 = onView(
            allOf(
                withId(R.id.switchPreview),
                childAtPosition(
                    childAtPosition(
                        withClassName(`is`("android.widget.LinearLayout")),
                        0
                    ),
                    14
                ),
                isDisplayed()
            )
        )
        switchMaterial2.perform(click())

        val materialButton6 = onView(
            allOf(
                withId(R.id.bouton_submit), withText("Continue"),
                childAtPosition(
                    childAtPosition(
                        withClassName(`is`("android.widget.LinearLayout")),
                        0
                    ),
                    17
                ),
                isDisplayed()
            )
        )
        materialButton6.perform(click())

        val cardView = onView(
            allOf(
                withId(R.id.card_irrigation222),
                withParent(withParent(withId(R.id.nav_host_fragment))),
                isDisplayed()
            )
        )
        cardView.check(matches(isDisplayed()))

        val materialButton7 = onView(
            allOf(
                withId(R.id.bouton_confirm), withText("Confirm"),
                childAtPosition(
                    childAtPosition(
                        withId(R.id.nav_host_fragment),
                        0
                    ),
                    5
                ),
                isDisplayed()
            )
        )
        materialButton7.perform(click())

        val viewGroup = onView(
            allOf(
                withParent(
                    allOf(
                        withId(android.R.id.custom),
                        withParent(IsInstanceOf.instanceOf(android.widget.FrameLayout::class.java))
                    )
                ),
                isDisplayed()
            )
        )
        viewGroup.check(matches(isDisplayed()))

        val materialButton8 = onView(
            allOf(
                withId(R.id.yes), withText("Yes"),
                childAtPosition(
                    childAtPosition(
                        withId(android.R.id.custom),
                        0
                    ),
                    3
                ),
                isDisplayed()
            )
        )
        materialButton8.perform(click())

        val frameLayout2 = onView(
            allOf(IsInstanceOf.instanceOf(android.widget.FrameLayout::class.java), isDisplayed())
        )
        frameLayout2.check(matches(isDisplayed()))
    }

    private fun childAtPosition(
        parentMatcher: Matcher<View>, position: Int
    ): Matcher<View> {

        return object : TypeSafeMatcher<View>() {
            override fun describeTo(description: Description) {
                description.appendText("Child at position $position in parent ")
                parentMatcher.describeTo(description)
            }

            public override fun matchesSafely(view: View): Boolean {
                val parent = view.parent
                return parent is ViewGroup && parentMatcher.matches(parent)
                        && view == parent.getChildAt(position)
            }
        }
    }
}
