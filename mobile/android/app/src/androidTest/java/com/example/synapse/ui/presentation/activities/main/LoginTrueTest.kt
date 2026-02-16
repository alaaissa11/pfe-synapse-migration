package com.example.synapse.ui.presentation.activities.main


import android.os.Handler
import android.os.Looper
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
import org.hamcrest.Matchers.allOf
import org.hamcrest.TypeSafeMatcher
import org.hamcrest.core.IsInstanceOf
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith

@LargeTest
@RunWith(AndroidJUnit4::class)
class LoginTrueTest {

    @Rule
    @JvmField
    var mActivityScenarioRule = ActivityScenarioRule(MainActivity::class.java)

    @Test
    fun loginTrueTest() {
        val editText = onView(
            allOf(
                withId(R.id.editTextmail), withText("Email"),
                withParent(withParent(withId(R.id.textInputLayout))),
                isDisplayed()
            )
        )
        Handler(Looper.getMainLooper()).postDelayed({
            editText.check(matches(isDisplayed()))            // Your Code
        }, 6000)

        val editText2 = onView(
            allOf(
                withId(R.id.editTextpassword), withText("Password"),
                withParent(withParent(withId(R.id.textInputLayout22))),
                isDisplayed()
            )
        )
        Handler(Looper.getMainLooper()).postDelayed({
            editText2.check(matches(isDisplayed()))
        }, 6000)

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
        textInputEditText.perform(replaceText("marouene.khadhraoui@gmail.com"), closeSoftKeyboard())

        val editText3 = onView(
            allOf(
                withId(R.id.editTextmail), withText("marouene.khadhraoui@gmail.com"),
                withParent(withParent(withId(R.id.textInputLayout))),
                isDisplayed()
            )
        )
        editText3.check(matches(withText("marouene.khadhraoui@gmail.com")))

        val textInputEditText2 = onView(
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
        textInputEditText2.perform(replaceText("12345678"), closeSoftKeyboard())

        val editText4 = onView(
            allOf(
                withId(R.id.editTextpassword), withText("12345678"),
                withParent(withParent(withId(R.id.textInputLayout22))),
                isDisplayed()
            )
        )
        editText4.check(matches(withText("12345678")))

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

        val frameLayout = onView(
            allOf(IsInstanceOf.instanceOf(android.widget.FrameLayout::class.java), isDisplayed())
        )
        frameLayout.check(matches(isDisplayed()))

        val textView = onView(
            allOf(
                withId(R.id.textView2), withText("Amira"),
                withParent(withParent(IsInstanceOf.instanceOf(android.widget.LinearLayout::class.java))),
                isDisplayed()
            )
        )
        textView.check(matches(isDisplayed()))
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
