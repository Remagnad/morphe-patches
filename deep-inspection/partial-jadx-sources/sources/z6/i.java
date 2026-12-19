package z6;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.Layout;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationSet;
import android.view.animation.ScaleAnimation;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.widget.t4;
import c1.p;
import com.google.android.material.tabs.TabLayout;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import s2.e0;
import y0.k0;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class i extends LinearLayout {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final /* synthetic */ int f26232y = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g f26233e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TextView f26234h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ImageView f26235i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View f26236j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public g6.a f26237k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f26238l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TextView f26239m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ImageView f26240n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Drawable f26241o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f26242p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f26243q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f26244r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public RelativeLayout f26245s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public b f26246t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public View f26247u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public TextView f26248v;
    public TextView w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final /* synthetic */ TabLayout f26249x;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(TabLayout tabLayout, Context context) {
        super(context);
        this.f26249x = tabLayout;
        this.f26242p = 2;
        e0 e0Var = new e0(2, this);
        g(context);
        setGravity(17);
        setOrientation(!tabLayout.E ? 1 : 0);
        setClickable(true);
        setOnKeyListener(e0Var);
        if (tabLayout.V == 1) {
            WeakHashMap weakHashMap = y0.f25901a;
            l0.k(this, 0, tabLayout.f5262m, 0, tabLayout.f5264n);
        }
        this.f26244r = getResources().getDimensionPixelOffset(R.dimen.sesl_tab_icon_size);
    }

    private g6.a getBadge() {
        return this.f26237k;
    }

    private g6.a getOrCreateBadge() {
        if (this.f26237k == null) {
            this.f26237k = new g6.a(getContext());
        }
        d();
        g6.a aVar = this.f26237k;
        if (aVar != null) {
            return aVar;
        }
        throw new IllegalStateException("Unable to create badge");
    }

    public final void a(int i6) {
        View view = this.f26247u;
        if (view != null) {
            TabLayout tabLayout = this.f26249x;
            if (tabLayout.V == 1 && tabLayout.w == 0) {
                view.setAlpha(1.0f);
                AnimationSet animationSet = new AnimationSet(true);
                animationSet.setFillAfter(true);
                if (i6 == 0) {
                    AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
                    alphaAnimation.setDuration(100L);
                    alphaAnimation.setFillAfter(true);
                    animationSet.addAnimation(alphaAnimation);
                    ScaleAnimation scaleAnimation = new ScaleAnimation(0.95f, 1.0f, 0.95f, 1.0f, 1, 0.5f, 1, 0.5f);
                    scaleAnimation.setDuration(350L);
                    scaleAnimation.setInterpolator(e.a.f9125b);
                    scaleAnimation.setFillAfter(true);
                    animationSet.addAnimation(scaleAnimation);
                    this.f26247u.startAnimation(animationSet);
                    return;
                }
                if ((i6 == 1 || i6 == 3) && this.f26247u.getAnimation() != null) {
                    if (!this.f26247u.getAnimation().hasEnded()) {
                        this.f26247u.getAnimation().setAnimationListener(new p3.g(this, 2));
                        return;
                    }
                    AlphaAnimation alphaAnimation2 = new AlphaAnimation(1.0f, 0.0f);
                    alphaAnimation2.setDuration(400L);
                    alphaAnimation2.setFillAfter(true);
                    animationSet.addAnimation(alphaAnimation2);
                    this.f26247u.startAnimation(animationSet);
                }
            }
        }
    }

    public final void b(View view) {
        if ((this.f26237k != null) && view != null) {
            setClipChildren(false);
            setClipToPadding(false);
            ViewGroup viewGroup = (ViewGroup) getParent();
            if (viewGroup != null) {
                viewGroup.setClipChildren(false);
                viewGroup.setClipToPadding(false);
            }
            g6.a aVar = this.f26237k;
            Rect rect = new Rect();
            view.getDrawingRect(rect);
            aVar.setBounds(rect);
            aVar.f(view, null);
            if (aVar.c() != null) {
                aVar.c().setForeground(aVar);
            } else {
                view.getOverlay().add(aVar);
            }
            this.f26236j = view;
        }
    }

    public final void c() {
        if (this.f26237k != null) {
            setClipChildren(true);
            setClipToPadding(true);
            ViewGroup viewGroup = (ViewGroup) getParent();
            if (viewGroup != null) {
                viewGroup.setClipChildren(true);
                viewGroup.setClipToPadding(true);
            }
            View view = this.f26236j;
            if (view != null) {
                g6.a aVar = this.f26237k;
                if (aVar != null) {
                    if (aVar.c() != null) {
                        aVar.c().setForeground(null);
                    } else {
                        view.getOverlay().remove(aVar);
                    }
                }
                this.f26236j = null;
            }
        }
    }

    public final void d() {
        g gVar;
        if (this.f26237k != null) {
            if (this.f26238l != null) {
                c();
                return;
            }
            ImageView imageView = this.f26235i;
            if (imageView != null && (gVar = this.f26233e) != null && gVar.f26220b != null) {
                if (this.f26236j == imageView) {
                    e(imageView);
                    return;
                } else {
                    c();
                    b(this.f26235i);
                    return;
                }
            }
            TextView textView = this.f26234h;
            if (textView == null || this.f26233e == null) {
                c();
            } else if (this.f26236j == textView) {
                e(textView);
            } else {
                c();
                b(this.f26234h);
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.f26241o;
        if (drawable == null || !drawable.isStateful()) {
            return;
        }
        this.f26241o.setState(drawableState);
    }

    public final void e(View view) {
        g6.a aVar = this.f26237k;
        if ((aVar != null) && view == this.f26236j) {
            Rect rect = new Rect();
            view.getDrawingRect(rect);
            aVar.setBounds(rect);
            aVar.f(view, null);
        }
    }

    /* JADX WARN: Code duplicated, block: B:130:0x022a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:131:0x022c  */
    /* JADX WARN: Code duplicated, block: B:135:0x023e  */
    /* JADX WARN: Code duplicated, block: B:139:0x024b  */
    /* JADX WARN: Code duplicated, block: B:162:0x028e  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void f() {
        boolean z2;
        int i6;
        Object[] objArr;
        RelativeLayout relativeLayout;
        ImageView imageView;
        TextView textView;
        Drawable drawable;
        RelativeLayout relativeLayout2;
        int i10;
        g gVar = this.f26233e;
        View view = gVar != null ? gVar.f26224f : null;
        if (view != null) {
            ViewParent parent = view.getParent();
            if (parent != this) {
                if (parent != null) {
                    ((ViewGroup) parent).removeView(view);
                }
                addView(view);
            }
            this.f26238l = view;
            TextView textView2 = this.f26234h;
            if (textView2 != null) {
                textView2.setVisibility(8);
            }
            ImageView imageView2 = this.f26235i;
            if (imageView2 != null) {
                imageView2.setVisibility(8);
                this.f26235i.setImageDrawable(null);
            }
            TextView textView3 = this.w;
            if (textView3 != null) {
                textView3.setVisibility(8);
            }
            TextView textView4 = (TextView) view.findViewById(android.R.id.text1);
            this.f26239m = textView4;
            if (textView4 != null) {
                this.f26242p = p.b(textView4);
            }
            this.f26240n = (ImageView) view.findViewById(android.R.id.icon);
        } else {
            View view2 = this.f26238l;
            if (view2 != null) {
                removeView(view2);
                this.f26238l = null;
            }
            this.f26239m = null;
            this.f26240n = null;
        }
        char c3 = 1;
        char c7 = 1;
        if (this.f26238l != null || this.f26233e == null) {
            TextView textView5 = this.f26239m;
            if (textView5 != null || this.f26240n != null) {
                h(this.f26240n, textView5);
            }
        } else {
            RelativeLayout relativeLayout3 = this.f26245s;
            TabLayout tabLayout = this.f26249x;
            if (relativeLayout3 == null) {
                if (tabLayout.V == 2) {
                    this.f26245s = (RelativeLayout) LayoutInflater.from(getContext()).inflate(R.layout.sesl_tabs_sub_tab_layout, (ViewGroup) this, false);
                } else {
                    RelativeLayout relativeLayout4 = (RelativeLayout) LayoutInflater.from(getContext()).inflate(R.layout.sesl_tabs_main_tab_layout, (ViewGroup) this, false);
                    this.f26245s = relativeLayout4;
                    View viewFindViewById = relativeLayout4.findViewById(R.id.main_tab_touch_background);
                    this.f26247u = viewFindViewById;
                    if (viewFindViewById != null && this.f26233e.f26220b == null) {
                        Context context = getContext();
                        int i11 = k9.a.a0(getContext()) ? R.drawable.sesl_tablayout_maintab_touch_background_light : R.drawable.sesl_tablayout_maintab_touch_background_dark;
                        Object obj = n0.g.f17990a;
                        Drawable drawableB = o0.b.b(context, i11);
                        WeakHashMap weakHashMap = y0.f25901a;
                        k0.q(viewFindViewById, drawableB);
                        this.f26247u.setAlpha(0.0f);
                    }
                }
            }
            if (this.f26246t == null) {
                this.f26246t = (b) this.f26245s.findViewById(R.id.indicator);
            }
            if (tabLayout.V == 2) {
                b bVar = this.f26246t;
                if (bVar != null && (i10 = tabLayout.f5261l0) != -1) {
                    bVar.setSelectedIndicatorColor(i10);
                }
            } else {
                b bVar2 = this.f26246t;
                if (bVar2 != null) {
                    bVar2.setSelectedIndicatorColor(tabLayout.f5255i0);
                }
            }
            if (this.f26234h == null) {
                this.f26234h = (TextView) this.f26245s.findViewById(R.id.title);
            }
            this.f26242p = p.b(this.f26234h);
            this.f26234h.setTextAppearance(tabLayout.f5266o);
            if (isSelected()) {
                this.f26234h.setTypeface(tabLayout.W);
            } else {
                this.f26234h.setTypeface(tabLayout.f5245a0);
            }
            TabLayout.a(tabLayout, this.f26234h, (int) tabLayout.f5275u);
            this.f26234h.setTextColor(tabLayout.f5268p);
            if (tabLayout.V == 2) {
                if (this.w == null) {
                    this.w = (TextView) this.f26245s.findViewById(R.id.sub_title);
                }
                TextView textView6 = this.w;
                if (textView6 != null) {
                    textView6.setTextAppearance(tabLayout.f5267o0);
                    this.w.setTextColor(tabLayout.f5269p0);
                }
                TextView textView7 = this.w;
                if (textView7 != null) {
                    TabLayout.a(tabLayout, textView7, tabLayout.f5271q0);
                }
            }
            if (this.f26235i == null && (relativeLayout2 = this.f26245s) != null) {
                this.f26235i = (ImageView) relativeLayout2.findViewById(R.id.icon);
            }
            Drawable drawableMutate = (gVar == null || (drawable = gVar.f26220b) == null) ? null : drawable.mutate();
            if (drawableMutate != null) {
                s0.b.h(drawableMutate, tabLayout.f5270q);
                PorterDuff.Mode mode = tabLayout.f5274t;
                if (mode != null) {
                    s0.b.i(drawableMutate, mode);
                }
            }
            TextView textView8 = this.f26234h;
            TextView textView9 = this.w;
            h(this.f26235i, textView8);
            if (textView9 != null) {
                g gVar2 = this.f26233e;
                CharSequence charSequence = gVar2 != null ? gVar2.f26228j : null;
                RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) textView8.getLayoutParams();
                if (!TextUtils.isEmpty(charSequence)) {
                    layoutParams.removeRule(13);
                    layoutParams.addRule(2, R.id.center_anchor);
                    textView9.setText(charSequence);
                    this.f26233e.getClass();
                    textView9.setVisibility(0);
                    setVisibility(0);
                } else {
                    layoutParams.addRule(13);
                    layoutParams.removeRule(2);
                    textView9.setVisibility(8);
                    textView9.setText((CharSequence) null);
                }
            }
            int i12 = -2;
            if (tabLayout.V == 2) {
                i12 = tabLayout.D != 0 ? -1 : -2;
                i6 = TextUtils.isEmpty(gVar != null ? gVar.f26228j : null) ^ true ? tabLayout.f5265n0 : tabLayout.f5263m0;
                RelativeLayout relativeLayout5 = this.f26245s;
                if (relativeLayout5 != null && relativeLayout5.getHeight() != i6) {
                    objArr = true;
                }
                relativeLayout = this.f26245s;
                if (relativeLayout == null && relativeLayout.getParent() == null) {
                    addView(this.f26245s, i12, i6);
                } else if (objArr != false) {
                    removeView(this.f26245s);
                    addView(this.f26245s, i12, i6);
                }
                d();
                imageView = this.f26235i;
                if (imageView != null) {
                    imageView.addOnLayoutChangeListener(new f.g(this, imageView, c7 == true ? 1 : 0));
                }
                textView = this.f26234h;
                if (textView != null) {
                    textView.addOnLayoutChangeListener(new f.g(this, textView, c3 == true ? 1 : 0));
                }
            } else if (this.f26233e.f26220b != null) {
                i6 = -1;
            } else {
                i6 = -1;
                i12 = -1;
            }
            objArr = false;
            relativeLayout = this.f26245s;
            if (relativeLayout == null) {
                if (objArr != false) {
                    removeView(this.f26245s);
                    addView(this.f26245s, i12, i6);
                }
            } else if (objArr != false) {
                removeView(this.f26245s);
                addView(this.f26245s, i12, i6);
            }
            d();
            imageView = this.f26235i;
            if (imageView != null) {
                imageView.addOnLayoutChangeListener(new f.g(this, imageView, c7 == true ? 1 : 0));
            }
            textView = this.f26234h;
            if (textView != null) {
                textView.addOnLayoutChangeListener(new f.g(this, textView, c3 == true ? 1 : 0));
            }
        }
        if (gVar != null && !TextUtils.isEmpty(gVar.f26222d)) {
            setContentDescription(gVar.f26222d);
        }
        if (gVar != null) {
            TabLayout tabLayout2 = gVar.f26225g;
            if (tabLayout2 == null) {
                throw new IllegalArgumentException("Tab not attached to a TabLayout");
            }
            int selectedTabPosition = tabLayout2.getSelectedTabPosition();
            z2 = (selectedTabPosition != -1 && selectedTabPosition == gVar.f26223e) == true;
        }
        setSelected(z2);
    }

    public final void g(Context context) {
        TabLayout tabLayout = this.f26249x;
        int i6 = tabLayout.w;
        if (i6 == 0 || tabLayout.V == 2) {
            this.f26241o = null;
        } else {
            Drawable drawableE = k9.c.E(context, i6);
            this.f26241o = drawableE;
            if (drawableE != null && drawableE.isStateful()) {
                this.f26241o.setState(getDrawableState());
            }
            Drawable drawable = this.f26241o;
            WeakHashMap weakHashMap = y0.f25901a;
            k0.q(this, drawable);
        }
        View view = this.f26247u;
        if (view != null) {
            view.setBackgroundTintList(tabLayout.f5272r);
        }
    }

    public int getContentHeight() {
        View[] viewArr = {this.f26234h, this.f26235i, this.f26238l};
        int iMax = 0;
        int iMin = 0;
        boolean z2 = false;
        for (int i6 = 0; i6 < 3; i6++) {
            View view = viewArr[i6];
            if (view != null && view.getVisibility() == 0) {
                iMin = z2 ? Math.min(iMin, view.getTop()) : view.getTop();
                iMax = z2 ? Math.max(iMax, view.getBottom()) : view.getBottom();
                z2 = true;
            }
        }
        return iMax - iMin;
    }

    public int getContentWidth() {
        View[] viewArr = {this.f26234h, this.f26235i, this.f26238l};
        int iMax = 0;
        int iMin = 0;
        boolean z2 = false;
        for (int i6 = 0; i6 < 3; i6++) {
            View view = viewArr[i6];
            if (view != null && view.getVisibility() == 0) {
                iMin = z2 ? Math.min(iMin, view.getLeft()) : view.getLeft();
                iMax = z2 ? Math.max(iMax, view.getRight()) : view.getRight();
                z2 = true;
            }
        }
        return iMax - iMin;
    }

    public g getTab() {
        return this.f26233e;
    }

    public final void h(ImageView imageView, TextView textView) {
        int iV;
        Drawable drawable;
        g gVar = this.f26233e;
        Drawable drawableMutate = (gVar == null || (drawable = gVar.f26220b) == null) ? null : drawable.mutate();
        TabLayout tabLayout = this.f26249x;
        if (drawableMutate != null) {
            s0.b.h(drawableMutate, tabLayout.f5270q);
            PorterDuff.Mode mode = tabLayout.f5274t;
            if (mode != null) {
                s0.b.i(drawableMutate, mode);
            }
        }
        g gVar2 = this.f26233e;
        CharSequence charSequence = gVar2 != null ? gVar2.f26221c : null;
        if (imageView != null) {
            if (drawableMutate != null) {
                imageView.setImageDrawable(drawableMutate);
                imageView.setVisibility(0);
                setVisibility(0);
            } else {
                imageView.setVisibility(8);
                imageView.setImageDrawable(null);
            }
        }
        boolean z2 = !TextUtils.isEmpty(charSequence);
        if (textView != null) {
            if (z2) {
                textView.setText(charSequence);
                this.f26233e.getClass();
                textView.setVisibility(0);
                setVisibility(0);
            } else {
                textView.setVisibility(8);
                textView.setText((CharSequence) null);
            }
        }
        if (imageView != null) {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) imageView.getLayoutParams();
            if (z2 && imageView.getVisibility() == 0) {
                iV = tabLayout.f5248d0;
                if (iV == -1) {
                    iV = (int) k9.a.v(getContext(), 8);
                }
            } else {
                iV = 0;
            }
            if (iV != y0.j.b(marginLayoutParams)) {
                y0.j.g(marginLayoutParams, iV);
                marginLayoutParams.bottomMargin = 0;
                imageView.setLayoutParams(marginLayoutParams);
                imageView.requestLayout();
                if (textView != null) {
                    RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                    layoutParams.addRule(13, 0);
                    layoutParams.addRule(15, 1);
                    layoutParams.addRule(17, R.id.icon);
                    textView.setLayoutParams(layoutParams);
                }
            }
        }
        g gVar3 = this.f26233e;
        t4.a(this, z2 ? null : gVar3 != null ? gVar3.f26222d : null);
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f26244r = getResources().getDimensionPixelOffset(R.dimen.sesl_tab_icon_size);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0076  */
    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        Object quantityString;
        Context context;
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        g6.a aVar = this.f26237k;
        if (aVar != null && aVar.isVisible()) {
            CharSequence contentDescription = getContentDescription();
            StringBuilder sb2 = new StringBuilder();
            sb2.append((Object) contentDescription);
            sb2.append(", ");
            g6.a aVar2 = this.f26237k;
            if (aVar2.isVisible()) {
                boolean zE = aVar2.e();
                g6.c cVar = aVar2.f11600k;
                if (!zE) {
                    quantityString = cVar.f11627b.f11616n;
                } else if (cVar.f11627b.f11617o == 0 || (context = (Context) aVar2.f11596e.get()) == null) {
                    quantityString = null;
                } else {
                    int iD = aVar2.d();
                    int i6 = aVar2.f11603n;
                    g6.b bVar = cVar.f11627b;
                    quantityString = iD <= i6 ? context.getResources().getQuantityString(bVar.f11617o, aVar2.d(), Integer.valueOf(aVar2.d())) : context.getString(bVar.f11618p, Integer.valueOf(i6));
                }
            } else {
                quantityString = null;
            }
            sb2.append(quantityString);
            accessibilityNodeInfo.setContentDescription(sb2.toString());
        }
        accessibilityNodeInfo.setCollectionItemInfo((AccessibilityNodeInfo.CollectionItemInfo) androidx.recyclerview.widget.y0.d(0, 1, this.f26233e.f26223e, 1, isSelected()).f3551e);
        if (isSelected()) {
            accessibilityNodeInfo.setClickable(false);
            accessibilityNodeInfo.removeAction((AccessibilityNodeInfo.AccessibilityAction) z0.f.f26190e.f26198a);
        }
        accessibilityNodeInfo.getExtras().putCharSequence("AccessibilityNodeInfo.roleDescription", getResources().getString(R.string.item_view_role_description));
        TextView textView = this.f26248v;
        if (textView == null || textView.getVisibility() != 0 || this.f26248v.getContentDescription() == null) {
            return;
        }
        accessibilityNodeInfo.setContentDescription(((Object) getContentDescription()) + ", " + ((Object) this.f26248v.getContentDescription()));
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        TextView textView;
        super.onLayout(z2, i6, i10, i11, i12);
        View view = this.f26247u;
        if (view != null) {
            view.setLeft(0);
            View view2 = this.f26247u;
            RelativeLayout relativeLayout = this.f26245s;
            view2.setRight(relativeLayout != null ? relativeLayout.getWidth() : i11 - i6);
            if (this.f26247u.getAnimation() != null && this.f26247u.getAnimation().hasEnded()) {
                this.f26247u.setAlpha(0.0f);
            }
        }
        if (this.f26235i == null || this.f26233e.f26220b == null || (textView = this.f26234h) == null || this.f26246t == null || this.f26245s == null) {
            return;
        }
        int measuredWidth = textView.getMeasuredWidth() + this.f26244r;
        int i13 = this.f26249x.f5248d0;
        if (i13 != -1) {
            measuredWidth += i13;
        }
        int iAbs = Math.abs((getWidth() - measuredWidth) / 2);
        if (!k9.a.Y(this)) {
            if (this.f26235i.getLeft() == this.f26245s.getLeft()) {
                this.f26234h.offsetLeftAndRight(iAbs);
                this.f26235i.offsetLeftAndRight(iAbs);
                this.f26246t.offsetLeftAndRight(iAbs);
                return;
            }
            return;
        }
        int i14 = -iAbs;
        if (this.f26235i.getRight() == this.f26245s.getRight()) {
            this.f26234h.offsetLeftAndRight(i14);
            this.f26235i.offsetLeftAndRight(i14);
            this.f26246t.offsetLeftAndRight(i14);
        }
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00ca  */
    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        TextView textView;
        TextView textView2;
        TextView textView3;
        int size = View.MeasureSpec.getSize(i6);
        int mode = View.MeasureSpec.getMode(i6);
        TabLayout tabLayout = this.f26249x;
        int tabMaxWidth = tabLayout.getTabMaxWidth();
        int i11 = tabLayout.D;
        if (i11 != 11 && i11 != 12) {
            int i12 = tabLayout.f5250e0;
            if (i12 != -1) {
                i6 = View.MeasureSpec.makeMeasureSpec(i12, 1073741824);
            } else if (tabMaxWidth > 0 && (mode == 0 || size > tabMaxWidth)) {
                i6 = View.MeasureSpec.makeMeasureSpec(tabLayout.f5277x, Integer.MIN_VALUE);
            }
        } else if (mode == 0) {
            i6 = View.MeasureSpec.makeMeasureSpec(tabLayout.f5277x, 0);
        } else if (mode == 1073741824) {
            i6 = View.MeasureSpec.makeMeasureSpec(size, 1073741824);
        }
        super.onMeasure(i6, i10);
        TextView textView4 = this.f26234h;
        if (textView4 != null && this.f26238l == null) {
            float f10 = tabLayout.f5275u;
            TabLayout.a(tabLayout, textView4, (int) f10);
            if (tabLayout.V == 2 && (textView3 = this.w) != null) {
                TabLayout.a(tabLayout, textView3, tabLayout.f5271q0);
            }
            int i13 = this.f26242p;
            ImageView imageView = this.f26235i;
            boolean z2 = true;
            if (imageView == null || imageView.getVisibility() != 0) {
                TextView textView5 = this.f26234h;
                if (textView5 != null && textView5.getLineCount() > 1) {
                    f10 = tabLayout.f5276v;
                }
            } else {
                i13 = 1;
            }
            float textSize = this.f26234h.getTextSize();
            int lineCount = this.f26234h.getLineCount();
            int iB = p.b(this.f26234h);
            if (f10 != textSize || (iB >= 0 && i13 != iB)) {
                if (tabLayout.D == 1 && f10 > textSize && lineCount == 1) {
                    Layout layout = this.f26234h.getLayout();
                    if (layout == null) {
                        z2 = false;
                    } else if ((f10 / layout.getPaint().getTextSize()) * layout.getLineWidth(0) > (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight()) {
                        z2 = false;
                    }
                }
                if (z2) {
                    this.f26234h.setTextSize(0, f10);
                    TabLayout.a(tabLayout, this.f26234h, (int) f10);
                    if (tabLayout.V == 2 && (textView2 = this.w) != null) {
                        TabLayout.a(tabLayout, textView2, tabLayout.f5271q0);
                    }
                    this.f26234h.setMaxLines(i13);
                    super.onMeasure(i6, i10);
                }
            }
        }
        if (this.f26239m != null || this.f26245s == null || (textView = this.f26234h) == null || this.f26233e == null || tabLayout.D != 0 || tabLayout.V != 2) {
            return;
        }
        if (tabMaxWidth > 0) {
            textView.measure(tabMaxWidth, 0);
        } else {
            textView.measure(0, 0);
        }
        int measuredWidth = this.f26234h.getMeasuredWidth();
        ViewGroup.LayoutParams layoutParams = this.f26245s.getLayoutParams();
        layoutParams.width = (getContext().getResources().getDimensionPixelSize(R.dimen.sesl_tablayout_subtab_side_space) * 2) + measuredWidth;
        this.f26245s.setLayoutParams(layoutParams);
        super.onMeasure(View.MeasureSpec.makeMeasureSpec(layoutParams.width, Integer.MIN_VALUE), i10);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        View view;
        b bVar;
        TextView textView;
        if (isEnabled() && (view = this.f26233e.f26224f) == null) {
            if (motionEvent == null || view != null || this.f26234h == null) {
                return false;
            }
            int action = motionEvent.getAction() & ScoverState.TYPE_NFC_SMART_COVER;
            TabLayout tabLayout = this.f26249x;
            if (action == 0) {
                this.f26243q = false;
                if (this.f26233e.f26223e != tabLayout.getSelectedTabPosition() && (textView = this.f26234h) != null) {
                    textView.setTypeface(tabLayout.W);
                    TabLayout.v(this.f26234h, tabLayout.getSelectedTabTextColor());
                    b bVar2 = this.f26246t;
                    if (bVar2 != null) {
                        bVar2.c();
                    }
                    g gVarL = tabLayout.l(tabLayout.getSelectedTabPosition());
                    if (gVarL != null) {
                        TextView textView2 = gVarL.f26226h.f26234h;
                        if (textView2 != null) {
                            textView2.setTypeface(tabLayout.f5245a0);
                            TabLayout.v(gVarL.f26226h.f26234h, tabLayout.f5268p.getDefaultColor());
                        }
                        b bVar3 = gVarL.f26226h.f26246t;
                        if (bVar3 != null) {
                            bVar3.a();
                        }
                    }
                } else if (this.f26233e.f26223e == tabLayout.getSelectedTabPosition() && (bVar = this.f26246t) != null) {
                    bVar.c();
                }
                a(0);
            } else if (action == 1) {
                a(1);
                b bVar4 = this.f26246t;
                if (bVar4 != null) {
                    bVar4.d();
                    this.f26246t.onTouchEvent(motionEvent);
                }
                performClick();
                this.f26243q = true;
            } else if (action == 3) {
                this.f26234h.setTypeface(tabLayout.f5245a0);
                TabLayout.v(this.f26234h, tabLayout.f5268p.getDefaultColor());
                b bVar5 = this.f26246t;
                if (bVar5 != null && !bVar5.isSelected()) {
                    this.f26246t.a();
                }
                g gVarL2 = tabLayout.l(tabLayout.getSelectedTabPosition());
                if (gVarL2 != null) {
                    TextView textView3 = gVarL2.f26226h.f26234h;
                    if (textView3 != null) {
                        textView3.setTypeface(tabLayout.W);
                        TabLayout.v(gVarL2.f26226h.f26234h, tabLayout.getSelectedTabTextColor());
                    }
                    b bVar6 = gVarL2.f26226h.f26246t;
                    if (bVar6 != null) {
                        bVar6.b();
                    }
                }
                if (tabLayout.V == 1) {
                    a(3);
                } else {
                    b bVar7 = this.f26246t;
                    if (bVar7 != null && bVar7.isSelected()) {
                        this.f26246t.d();
                    }
                }
            }
            return super.onTouchEvent(motionEvent);
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public final boolean performClick() {
        if (this.f26243q) {
            this.f26243q = false;
            return true;
        }
        boolean zPerformClick = super.performClick();
        if (this.f26233e == null) {
            return zPerformClick;
        }
        if (!zPerformClick) {
            playSoundEffect(0);
        }
        this.f26233e.a();
        return true;
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        super.setEnabled(z2);
        View view = this.f26247u;
        if (view != null) {
            view.setVisibility(z2 ? 0 : 8);
        }
    }

    @Override // android.view.View
    public void setSelected(boolean z2) {
        if (isEnabled()) {
            if (isSelected() != z2) {
            }
            super.setSelected(z2);
            TextView textView = this.f26234h;
            if (textView != null) {
                textView.setSelected(z2);
            }
            ImageView imageView = this.f26235i;
            if (imageView != null) {
                imageView.setSelected(z2);
            }
            View view = this.f26238l;
            if (view != null) {
                view.setSelected(z2);
            }
            b bVar = this.f26246t;
            if (bVar != null) {
                bVar.setSelected(z2);
            }
            TextView textView2 = this.w;
            if (textView2 != null) {
                textView2.setSelected(z2);
            }
        }
    }

    public void setTab(g gVar) {
        if (gVar != this.f26233e) {
            this.f26233e = gVar;
            f();
        }
    }
}
