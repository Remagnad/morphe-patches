package androidx.fragment.app;

import android.R;
import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class ListFragment extends Fragment {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Handler f2025e = new Handler();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e f2026h = new e(3, this);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final s1 f2027i = new s1(this);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ListAdapter f2028j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ListView f2029k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f2030l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f2031m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public View f2032n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f2033o;

    public final void k() {
        if (this.f2029k != null) {
            return;
        }
        View view = getView();
        if (view == null) {
            throw new IllegalStateException("Content view not yet created");
        }
        if (view instanceof ListView) {
            this.f2029k = (ListView) view;
        } else {
            TextView textView = (TextView) view.findViewById(16711681);
            if (textView == null) {
                this.f2030l = view.findViewById(R.id.empty);
            } else {
                textView.setVisibility(8);
            }
            this.f2031m = view.findViewById(16711682);
            this.f2032n = view.findViewById(16711683);
            View viewFindViewById = view.findViewById(R.id.list);
            if (!(viewFindViewById instanceof ListView)) {
                if (viewFindViewById != null) {
                    throw new RuntimeException("Content has view with id attribute 'android.R.id.list' that is not a ListView class");
                }
                throw new RuntimeException("Your content must have a ListView whose id attribute is 'android.R.id.list'");
            }
            ListView listView = (ListView) viewFindViewById;
            this.f2029k = listView;
            View view2 = this.f2030l;
            if (view2 != null) {
                listView.setEmptyView(view2);
            }
        }
        this.f2033o = true;
        this.f2029k.setOnItemClickListener(this.f2027i);
        ListAdapter listAdapter = this.f2028j;
        if (listAdapter != null) {
            this.f2028j = listAdapter;
            ListView listView2 = this.f2029k;
            if (listView2 != null) {
                listView2.setAdapter(listAdapter);
                if (!this.f2033o) {
                    l(true, requireView().getWindowToken() != null);
                }
            }
        } else if (this.f2031m != null) {
            l(false, false);
        }
        this.f2025e.post(this.f2026h);
    }

    public final void l(boolean z2, boolean z3) {
        k();
        View view = this.f2031m;
        if (view == null) {
            throw new IllegalStateException("Can't be used with a custom content view");
        }
        if (this.f2033o == z2) {
            return;
        }
        this.f2033o = z2;
        if (z2) {
            if (z3) {
                view.startAnimation(AnimationUtils.loadAnimation(getContext(), R.anim.fade_out));
                this.f2032n.startAnimation(AnimationUtils.loadAnimation(getContext(), R.anim.fade_in));
            } else {
                view.clearAnimation();
                this.f2032n.clearAnimation();
            }
            this.f2031m.setVisibility(8);
            this.f2032n.setVisibility(0);
            return;
        }
        if (z3) {
            view.startAnimation(AnimationUtils.loadAnimation(getContext(), R.anim.fade_in));
            this.f2032n.startAnimation(AnimationUtils.loadAnimation(getContext(), R.anim.fade_out));
        } else {
            view.clearAnimation();
            this.f2032n.clearAnimation();
        }
        this.f2031m.setVisibility(0);
        this.f2032n.setVisibility(8);
    }

    @Override // androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        Context contextRequireContext = requireContext();
        FrameLayout frameLayout = new FrameLayout(contextRequireContext);
        LinearLayout linearLayout = new LinearLayout(contextRequireContext);
        linearLayout.setId(16711682);
        linearLayout.setOrientation(1);
        linearLayout.setVisibility(8);
        linearLayout.setGravity(17);
        linearLayout.addView(new ProgressBar(contextRequireContext, null, R.attr.progressBarStyleLarge), new FrameLayout.LayoutParams(-2, -2));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        FrameLayout frameLayout2 = new FrameLayout(contextRequireContext);
        frameLayout2.setId(16711683);
        TextView textView = new TextView(contextRequireContext);
        textView.setId(16711681);
        textView.setGravity(17);
        frameLayout2.addView(textView, new FrameLayout.LayoutParams(-1, -1));
        ListView listView = new ListView(contextRequireContext);
        listView.setId(R.id.list);
        listView.setDrawSelectorOnTop(false);
        frameLayout2.addView(listView, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(frameLayout2, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        return frameLayout;
    }

    @Override // androidx.fragment.app.Fragment
    public final void onDestroyView() {
        this.f2025e.removeCallbacks(this.f2026h);
        this.f2029k = null;
        this.f2033o = false;
        this.f2032n = null;
        this.f2031m = null;
        this.f2030l = null;
        super.onDestroyView();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        k();
    }
}
