package androidx.activity;

import android.content.res.Resources;
import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import android.view.Menu;
import android.view.MotionEvent;
import android.view.View;
import android.view.Window;
import android.view.animation.AnimationUtils;
import android.view.inputmethod.InputMethodManager;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.SeslProgressBar;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.l1;
import androidx.appcompat.widget.q3;
import androidx.appcompat.widget.u4;
import androidx.preference.EditTextPreferenceDialogFragmentCompat;
import androidx.preference.PreferenceFragment;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.PreferenceGroup;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.google.android.material.snackbar.SnackbarContentLayout;
import com.google.android.setupdesign.view.BottomScrollView;
import com.honeyspace.common.performance.FrameChecker;
import com.samsung.android.honeyboard.support.category.RepeatableCategoryImageButton;
import com.sec.android.app.launcher.R;
import f.x0;
import f3.t;
import f3.u;
import io.branch.search.BranchDeepViewFragment$Legacy;
import io.branch.search.BranchDeepViewFragment$Modern;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.concurrent.locks.ReentrantReadWriteLock;
import y0.c0;
import y0.e0;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f646e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f647h;

    public /* synthetic */ e(int i6, Object obj) {
        this.f646e = i6;
        this.f647h = obj;
    }

    public final om.i a() {
        u uVar = (u) this.f647h;
        om.i iVar = new om.i();
        Cursor cursorO = uVar.f10272a.o(new k3.a("SELECT * FROM room_table_modification_log WHERE invalidated = 1;"), null);
        while (cursorO.moveToNext()) {
            try {
                iVar.add(Integer.valueOf(cursorO.getInt(0)));
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(cursorO, th2);
                    throw th3;
                }
            }
        }
        k9.c.l(cursorO, null);
        tm.a.c(iVar);
        if (!iVar.isEmpty()) {
            if (((u) this.f647h).f10279h == null) {
                throw new IllegalStateException("Required value was null.".toString());
            }
            k3.j jVar = ((u) this.f647h).f10279h;
            if (jVar == null) {
                throw new IllegalArgumentException("Required value was null.".toString());
            }
            jVar.l();
        }
        return iVar;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // java.lang.Runnable
    public final void run() {
        long j10;
        androidx.appcompat.widget.n nVar;
        Set setA;
        qn.b bVar = null;
        switch (this.f646e) {
            case 0:
                try {
                    super/*android.app.Activity*/.onBackPressed();
                    return;
                } catch (IllegalStateException e3) {
                    if (!TextUtils.equals(e3.getMessage(), "Can not perform this action after onSaveInstanceState")) {
                        throw e3;
                    }
                    return;
                }
            case 1:
                f.g gVar = (f.g) this.f647h;
                int i6 = ((f.n) gVar.f9970i).f10054a.getResources().getConfiguration().orientation;
                f.n nVar2 = (f.n) gVar.f9970i;
                if (i6 != nVar2.K) {
                    View viewFindViewById = nVar2.f10056c.findViewById(R.id.parentPanel);
                    View viewFindViewById2 = viewFindViewById.findViewById(R.id.title_template);
                    View viewFindViewById3 = viewFindViewById.findViewById(R.id.scrollView);
                    View viewFindViewById4 = viewFindViewById.findViewById(R.id.topPanel);
                    View viewFindViewById5 = viewFindViewById.findViewById(R.id.buttonBarLayout);
                    View viewFindViewById6 = viewFindViewById.findViewById(R.id.customPanel);
                    View viewFindViewById7 = viewFindViewById.findViewById(R.id.contentPanel);
                    boolean z2 = (viewFindViewById6 == null || viewFindViewById6.getVisibility() == 8) ? false : true;
                    boolean z3 = (viewFindViewById4 == null || viewFindViewById4.getVisibility() == 8) ? false : true;
                    boolean z9 = (viewFindViewById7 == null || viewFindViewById7.getVisibility() == 8) ? false : true;
                    View view = nVar2.C;
                    boolean z10 = (view == null || view.getVisibility() == 8) ? false : true;
                    Resources resources = nVar2.f10054a.getResources();
                    if ((!z2 || z3 || z9) && !z10) {
                        viewFindViewById.setPadding(0, resources.getDimensionPixelSize(R.dimen.sesl_dialog_title_padding_top), 0, 0);
                    } else {
                        viewFindViewById.setPadding(0, 0, 0, 0);
                    }
                    if (viewFindViewById2 != null) {
                        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_dialog_padding_horizontal);
                        if (z2 && z3 && !z9) {
                            viewFindViewById2.setPadding(dimensionPixelSize, 0, dimensionPixelSize, 0);
                        } else {
                            viewFindViewById2.setPadding(dimensionPixelSize, 0, dimensionPixelSize, resources.getDimensionPixelSize(R.dimen.sesl_dialog_title_padding_bottom));
                        }
                    }
                    if (viewFindViewById3 != null) {
                        viewFindViewById3.setPadding(resources.getDimensionPixelSize(R.dimen.sesl_dialog_body_text_scroll_padding_start), 0, resources.getDimensionPixelSize(R.dimen.sesl_dialog_body_text_scroll_padding_end), resources.getDimensionPixelSize(R.dimen.sesl_dialog_body_text_padding_bottom));
                    }
                    if (viewFindViewById5 != null) {
                        int dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.sesl_dialog_button_bar_padding_horizontal);
                        viewFindViewById5.setPadding(dimensionPixelSize2, 0, dimensionPixelSize2, resources.getDimensionPixelSize(R.dimen.sesl_dialog_button_bar_padding_bottom));
                    }
                    ((View) gVar.f9969h).requestLayout();
                }
                f.n nVar3 = (f.n) gVar.f9970i;
                nVar3.K = nVar3.f10054a.getResources().getConfiguration().orientation;
                return;
            case 2:
                x0 x0Var = (x0) this.f647h;
                Window.Callback callback = x0Var.f10124b;
                Menu menuY = x0Var.y();
                k.l lVar = menuY instanceof k.l ? (k.l) menuY : null;
                if (lVar != null) {
                    lVar.w();
                }
                try {
                    menuY.clear();
                    if (!callback.onCreatePanelMenu(0, menuY) || !callback.onPreparePanel(0, null, menuY)) {
                        menuY.clear();
                    }
                    if (lVar != null) {
                        return;
                    } else {
                        return;
                    }
                } finally {
                    if (lVar != null) {
                        lVar.v();
                    }
                }
                break;
            case 3:
                g.d dVar = (g.d) this.f647h;
                dVar.a(true);
                dVar.invalidateSelf();
                return;
            case 4:
                l1 l1Var = (l1) this.f647h;
                l1Var.f1144r = null;
                l1Var.drawableStateChanged();
                return;
            case 5:
                SeslProgressBar seslProgressBar = (SeslProgressBar) ((q3) this.f647h).f1250a.get();
                if (seslProgressBar == null) {
                    return;
                }
                ((AnimatedVectorDrawable) seslProgressBar.I).start();
                return;
            case 6:
                ActionMenuView actionMenuView = ((Toolbar) this.f647h).f919e;
                if (actionMenuView == null || (nVar = actionMenuView.f777z) == null) {
                    return;
                }
                nVar.l();
                return;
            case 7:
                ((u4) this.f647h).getClass();
                return;
            case 8:
                c1.g gVar2 = (c1.g) this.f647h;
                if (gVar2.f3944u) {
                    if (gVar2.f3942s) {
                        gVar2.f3942s = false;
                        c1.a aVar = gVar2.f3930e;
                        aVar.getClass();
                        long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
                        aVar.f3924e = jCurrentAnimationTimeMillis;
                        aVar.f3926g = -1L;
                        aVar.f3925f = jCurrentAnimationTimeMillis;
                        aVar.f3927h = 0.5f;
                    }
                    c1.a aVar2 = gVar2.f3930e;
                    if ((aVar2.f3926g > 0 && AnimationUtils.currentAnimationTimeMillis() > aVar2.f3926g + ((long) aVar2.f3928i)) || !gVar2.f()) {
                        gVar2.f3944u = false;
                        return;
                    }
                    if (gVar2.f3943t) {
                        gVar2.f3943t = false;
                        long jUptimeMillis = SystemClock.uptimeMillis();
                        MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                        gVar2.f3932i.onTouchEvent(motionEventObtain);
                        motionEventObtain.recycle();
                    }
                    if (aVar2.f3925f == 0) {
                        throw new RuntimeException("Cannot compute scroll delta before calling start()");
                    }
                    long jCurrentAnimationTimeMillis2 = AnimationUtils.currentAnimationTimeMillis();
                    float fA = aVar2.a(jCurrentAnimationTimeMillis2);
                    long j11 = jCurrentAnimationTimeMillis2 - aVar2.f3925f;
                    aVar2.f3925f = jCurrentAnimationTimeMillis2;
                    c1.h.b(gVar2.w, (int) (j11 * ((fA * 4.0f) + ((-4.0f) * fA * fA)) * aVar2.f3923d));
                    View view2 = gVar2.f3932i;
                    WeakHashMap weakHashMap = y0.f25901a;
                    k0.m(view2, this);
                    return;
                }
                return;
            case 9:
                ((androidx.customview.widget.g) this.f647h).r(0);
                return;
            case 10:
                android.support.v4.media.e.w(this.f647h);
                SystemClock.uptimeMillis();
                throw null;
            case 11:
                ((EditTextPreferenceDialogFragmentCompat) this.f647h).p();
                return;
            case 12:
                RecyclerView recyclerView = ((PreferenceFragment) this.f647h).f3009i;
                recyclerView.focusableViewAvailable(recyclerView);
                return;
            case 13:
                RecyclerView recyclerView2 = ((PreferenceFragmentCompat) this.f647h).f3025i;
                recyclerView2.focusableViewAvailable(recyclerView2);
                return;
            case 14:
                synchronized (this) {
                    ((PreferenceGroup) this.f647h).f3039d0.clear();
                    break;
                }
                return;
            case 15:
                ((androidx.preference.b) this.f647h).g();
                return;
            case 16:
                ReentrantReadWriteLock.ReadLock lock = ((u) this.f647h).f10272a.f10178i.readLock();
                gi.k.l(lock, "readWriteLock.readLock()");
                lock.lock();
                try {
                    try {
                        if (((u) this.f647h).b() && ((u) this.f647h).f10277f.compareAndSet(true, false) && !((u) this.f647h).f10272a.k()) {
                            k3.b writableDatabase = ((u) this.f647h).f10272a.h().getWritableDatabase();
                            writableDatabase.z();
                            try {
                                setA = a();
                                writableDatabase.y();
                                writableDatabase.H();
                                lock.unlock();
                                ((u) this.f647h).getClass();
                                if (!setA.isEmpty()) {
                                    u uVar = (u) this.f647h;
                                    synchronized (uVar.f10281j) {
                                        Iterator it = uVar.f10281j.iterator();
                                        while (true) {
                                            m.e eVar = (m.e) it;
                                            if (eVar.hasNext()) {
                                                ((t) ((Map.Entry) eVar.next()).getValue()).a(setA);
                                            }
                                        }
                                    }
                                    return;
                                }
                                return;
                            } catch (Throwable th2) {
                                writableDatabase.H();
                                throw th2;
                            }
                        }
                        lock.unlock();
                        ((u) this.f647h).getClass();
                        return;
                    } catch (Throwable th3) {
                        lock.unlock();
                        ((u) this.f647h).getClass();
                        throw th3;
                    }
                } catch (SQLiteException e10) {
                    Log.e("ROOM", "Cannot run invalidation tracker. Is the db closed?", e10);
                    setA = nm.q.f18315e;
                } catch (IllegalStateException e11) {
                    Log.e("ROOM", "Cannot run invalidation tracker. Is the db closed?", e11);
                    setA = nm.q.f18315e;
                }
                break;
            case 17:
                ViewPager viewPager = (ViewPager) this.f647h;
                viewPager.setScrollState(0);
                viewPager.p();
                return;
            case 18:
                ((c6.b) ((e) this.f647h).f647h).h(0);
                return;
            case 19:
                c6.b bVar2 = (c6.b) this.f647h;
                if (bVar2.f4118m.b() && bVar2.f4117l.b()) {
                    return;
                }
                bVar2.f4112e.runOnUiThread(new e(18, this));
                return;
            case 20:
                c6.g gVar3 = (c6.g) this.f647h;
                if (gVar3.f4143f) {
                    gVar3.f4138a.unbindService(gVar3);
                    gVar3.f4143f = false;
                    return;
                }
                return;
            case 21:
                j6.d dVar2 = (j6.d) this.f647h;
                dVar2.f14865b = false;
                androidx.customview.widget.g gVar4 = ((BottomSheetBehavior) dVar2.f14867d).K;
                if (gVar4 != null && gVar4.h()) {
                    dVar2.b(dVar2.f14864a);
                    return;
                }
                BottomSheetBehavior bottomSheetBehavior = (BottomSheetBehavior) dVar2.f14867d;
                if (bottomSheetBehavior.J == 2) {
                    bottomSheetBehavior.E(dVar2.f14864a);
                    return;
                }
                return;
            case 22:
                View view3 = (View) this.f647h;
                ((InputMethodManager) view3.getContext().getSystemService("input_method")).showSoftInput(view3, 1);
                return;
            case 23:
                k.e eVar2 = (k.e) this.f647h;
                e0 e0Var = new e0(((SnackbarContentLayout) eVar2.f15881h).f5230k);
                int measuredHeight = ((SnackbarContentLayout) eVar2.f15881h).f5227h.getMeasuredHeight() / 2;
                e0Var.a(((SnackbarContentLayout) eVar2.f15881h).f5227h, c0.a(measuredHeight, measuredHeight, measuredHeight, measuredHeight));
                ((SnackbarContentLayout) eVar2.f15881h).f5230k.setTouchDelegate(e0Var);
                return;
            case 24:
                BottomScrollView bottomScrollView = (BottomScrollView) this.f647h;
                int i10 = BottomScrollView.f5469k;
                bottomScrollView.a();
                return;
            case 25:
                RepeatableCategoryImageButton.a((RepeatableCategoryImageButton) ((fe.g) this.f647h).f11187j, false);
                return;
            case 26:
                ((BranchDeepViewFragment$Legacy) this.f647h).dismiss();
                return;
            case 27:
                ((BranchDeepViewFragment$Modern) this.f647h).dismiss();
                return;
        }
        while (true) {
            nn.h hVar = (nn.h) this.f647h;
            long jNanoTime = System.nanoTime();
            synchronized (hVar) {
                long j12 = Long.MIN_VALUE;
                qn.b bVar3 = bVar;
                int i11 = 0;
                int i12 = 0;
                for (qn.b bVar4 : hVar.f18405d) {
                    if (hVar.a(bVar4, jNanoTime) > 0) {
                        i12++;
                    } else {
                        i11++;
                        long j13 = jNanoTime - bVar4.f21053o;
                        if (j13 > j12) {
                            j12 = j13;
                            bVar3 = bVar4;
                        }
                    }
                }
                j10 = hVar.f18403b;
                if (j12 >= j10 || i11 > hVar.f18402a) {
                    hVar.f18405d.remove(bVar3);
                    on.c.e(bVar3.f21043e);
                    j10 = 0;
                } else if (i11 > 0) {
                    j10 -= j12;
                } else if (i12 <= 0) {
                    hVar.f18407f = false;
                    j10 = -1;
                }
            }
            if (j10 == -1) {
                return;
            }
            if (j10 > 0) {
                long j14 = j10 / FrameChecker.TIME_CONVERT_MS_TO_NS;
                long j15 = j10 - (FrameChecker.TIME_CONVERT_MS_TO_NS * j14);
                synchronized (((nn.h) this.f647h)) {
                    try {
                        ((nn.h) this.f647h).wait(j14, (int) j15);
                    } catch (InterruptedException unused) {
                    }
                }
            }
            bVar = null;
        }
    }
}
