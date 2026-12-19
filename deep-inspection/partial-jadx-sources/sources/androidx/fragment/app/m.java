package androidx.fragment.app;

import android.animation.Animator;
import android.content.Context;
import android.graphics.Rect;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import androidx.appcompat.widget.b3;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class m extends v1 {
    public m(ViewGroup viewGroup) {
        super(viewGroup);
    }

    public static void j(u1 u1Var) {
        android.support.v4.media.e.a(u1Var.f2208a, u1Var.f2210c.mView);
    }

    public static void k(ArrayList arrayList, View view) {
        if (!(view instanceof ViewGroup)) {
            if (arrayList.contains(view)) {
                return;
            }
            arrayList.add(view);
            return;
        }
        if (!arrayList.contains(view)) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            if (y0.q0.k(view) != null) {
                arrayList.add(view);
            }
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = viewGroup.getChildAt(i6);
            if (childAt.getVisibility() == 0) {
                k(arrayList, childAt);
            }
        }
    }

    public static void l(androidx.collection.b bVar, View view) {
        WeakHashMap weakHashMap = y0.y0.f25901a;
        String strK = y0.q0.k(view);
        if (strK != null) {
            bVar.put(strK, view);
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                View childAt = viewGroup.getChildAt(i6);
                if (childAt.getVisibility() == 0) {
                    l(bVar, childAt);
                }
            }
        }
    }

    public static void m(androidx.collection.b bVar, Collection collection) {
        Iterator<Map.Entry<Object, Object>> it = bVar.entrySet().iterator();
        while (it.hasNext()) {
            View view = (View) it.next().getValue();
            WeakHashMap weakHashMap = y0.y0.f25901a;
            if (!collection.contains(y0.q0.k(view))) {
                it.remove();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:161:0x04d4  */
    /* JADX WARN: Code duplicated, block: B:163:0x04d9  */
    /* JADX WARN: Code duplicated, block: B:165:0x04df  */
    /* JADX WARN: Code duplicated, block: B:168:0x04ed  */
    /* JADX WARN: Code duplicated, block: B:169:0x04f4  */
    @Override // androidx.fragment.app.v1
    public final void b(ArrayList arrayList, boolean z2) {
        ArrayList arrayList2;
        HashMap map;
        u1 u1Var;
        u1 u1Var2;
        String str;
        boolean z3;
        u1 u1Var3;
        String str2;
        u1 u1Var4;
        View view;
        ArrayList arrayList3;
        String str3;
        HashMap map2;
        View view2;
        View view3;
        ArrayList arrayList4;
        Iterator it;
        String str4;
        ArrayList arrayList5;
        Iterator it2 = arrayList.iterator();
        u1 u1Var5 = null;
        u1 u1Var6 = null;
        while (it2.hasNext()) {
            u1 u1Var7 = (u1) it2.next();
            int iC = android.support.v4.media.e.c(u1Var7.f2210c.mView);
            int iG = b3.g(u1Var7.f2208a);
            if (iG != 0) {
                if (iG != 1) {
                    if (iG == 2 || iG == 3) {
                    }
                } else if (iC != 2) {
                    u1Var6 = u1Var7;
                }
            }
            if (iC == 2 && u1Var5 == null) {
                u1Var5 = u1Var7;
            }
        }
        String str5 = " to ";
        String str6 = "FragmentManager";
        if (x0.I(2)) {
            Log.v("FragmentManager", "Executing operations from " + u1Var5 + " to " + u1Var6);
        }
        ArrayList arrayList6 = new ArrayList();
        ArrayList<l> arrayList7 = new ArrayList();
        ArrayList arrayList8 = new ArrayList(arrayList);
        Fragment fragment = ((u1) arrayList.get(arrayList.size() - 1)).f2210c;
        Iterator it3 = arrayList.iterator();
        while (it3.hasNext()) {
            x xVar = ((u1) it3.next()).f2210c.mAnimationInfo;
            x xVar2 = fragment.mAnimationInfo;
            xVar.f2231b = xVar2.f2231b;
            xVar.f2232c = xVar2.f2232c;
            xVar.f2233d = xVar2.f2233d;
            xVar.f2234e = xVar2.f2234e;
        }
        Iterator it4 = arrayList.iterator();
        while (it4.hasNext()) {
            u1 u1Var8 = (u1) it4.next();
            u0.d dVar = new u0.d();
            u1Var8.d();
            u1Var8.f2212e.add(dVar);
            arrayList6.add(new j(u1Var8, dVar, z2));
            u0.d dVar2 = new u0.d();
            u1Var8.d();
            u1Var8.f2212e.add(dVar2);
            arrayList7.add(new l(u1Var8, dVar2, z2, !z2 ? u1Var8 != u1Var6 : u1Var8 != u1Var5));
            u1Var8.f2211d.add(new android.support.v4.media.i(this, arrayList8, 4, u1Var8));
        }
        HashMap map3 = new HashMap();
        Iterator it5 = arrayList7.iterator();
        q1 q1Var = null;
        while (it5.hasNext()) {
            l lVar = (l) it5.next();
            if (lVar.b()) {
                arrayList5 = arrayList6;
                it = it5;
                str4 = str5;
            } else {
                Object obj = lVar.f2157c;
                q1 q1VarC = lVar.c(obj);
                Object obj2 = lVar.f2159e;
                it = it5;
                q1 q1VarC2 = lVar.c(obj2);
                str4 = str5;
                arrayList5 = arrayList6;
                u1 u1Var9 = lVar.f2152a;
                if (q1VarC != null && q1VarC2 != null && q1VarC != q1VarC2) {
                    throw new IllegalArgumentException("Mixing framework transitions and AndroidX transitions is not allowed. Fragment " + u1Var9.f2210c + " returned Transition " + obj + " which uses a different Transition  type than its shared element transition " + obj2);
                }
                if (q1VarC != null) {
                    q1VarC2 = q1VarC;
                }
                if (q1Var == null) {
                    q1Var = q1VarC2;
                } else if (q1VarC2 != null && q1Var != q1VarC2) {
                    throw new IllegalArgumentException("Mixing framework transitions and AndroidX transitions is not allowed. Fragment " + u1Var9.f2210c + " returned Transition " + obj + " which uses a different Transition  type than other Fragments.");
                }
            }
            it5 = it;
            str5 = str4;
            arrayList6 = arrayList5;
        }
        ArrayList<j> arrayList9 = arrayList6;
        String str7 = str5;
        ViewGroup viewGroup = this.f2217a;
        if (q1Var == null) {
            for (l lVar2 : arrayList7) {
                map3.put(lVar2.f2152a, Boolean.FALSE);
                lVar2.a();
            }
            map = map3;
            u1Var = u1Var5;
            u1Var2 = u1Var6;
            arrayList2 = arrayList8;
            z3 = false;
            str = "FragmentManager";
        } else {
            View view4 = new View(viewGroup.getContext());
            Rect rect = new Rect();
            ArrayList arrayList10 = new ArrayList();
            ArrayList arrayList11 = new ArrayList();
            androidx.collection.b bVar = new androidx.collection.b();
            Iterator it6 = arrayList7.iterator();
            u1 u1Var10 = u1Var5;
            arrayList2 = arrayList8;
            View view5 = null;
            Object obj3 = null;
            boolean z9 = false;
            u1 u1Var11 = u1Var6;
            while (it6.hasNext()) {
                Iterator it7 = it6;
                Object obj4 = ((l) it6.next()).f2159e;
                if (!(obj4 != null) || u1Var10 == null || u1Var11 == null) {
                    arrayList3 = arrayList7;
                    str3 = str6;
                    map2 = map3;
                    view2 = view4;
                } else {
                    Object objR = q1Var.r(q1Var.f(obj4));
                    Fragment fragment2 = u1Var11.f2210c;
                    arrayList3 = arrayList7;
                    ArrayList<String> sharedElementSourceNames = fragment2.getSharedElementSourceNames();
                    Fragment fragment3 = u1Var10.f2210c;
                    HashMap map4 = map3;
                    ArrayList<String> sharedElementSourceNames2 = fragment3.getSharedElementSourceNames();
                    view2 = view4;
                    ArrayList<String> sharedElementTargetNames = fragment3.getSharedElementTargetNames();
                    Rect rect2 = rect;
                    q1 q1Var2 = q1Var;
                    int i6 = 0;
                    while (i6 < sharedElementTargetNames.size()) {
                        int iIndexOf = sharedElementSourceNames.indexOf(sharedElementTargetNames.get(i6));
                        ArrayList<String> arrayList12 = sharedElementTargetNames;
                        if (iIndexOf != -1) {
                            sharedElementSourceNames.set(iIndexOf, sharedElementSourceNames2.get(i6));
                        }
                        i6++;
                        sharedElementTargetNames = arrayList12;
                    }
                    ArrayList<String> sharedElementTargetNames2 = fragment2.getSharedElementTargetNames();
                    if (z2) {
                        fragment3.getEnterTransitionCallback();
                        fragment2.getExitTransitionCallback();
                    } else {
                        fragment3.getExitTransitionCallback();
                        fragment2.getEnterTransitionCallback();
                    }
                    int i10 = 0;
                    for (int size = sharedElementSourceNames.size(); i10 < size; size = size) {
                        bVar.put(sharedElementSourceNames.get(i10), sharedElementTargetNames2.get(i10));
                        i10++;
                    }
                    if (x0.I(2)) {
                        Log.v(str6, ">>> entering view names <<<");
                        for (Iterator<String> it8 = sharedElementTargetNames2.iterator(); it8.hasNext(); it8 = it8) {
                            Log.v(str6, "Name: " + it8.next());
                        }
                        Log.v(str6, ">>> exiting view names <<<");
                        for (Iterator<String> it9 = sharedElementSourceNames.iterator(); it9.hasNext(); it9 = it9) {
                            Log.v(str6, "Name: " + it9.next());
                        }
                    }
                    androidx.collection.b bVar2 = new androidx.collection.b();
                    l(bVar2, fragment3.mView);
                    androidx.collection.j.h(bVar2, sharedElementSourceNames);
                    androidx.collection.j.h(bVar, bVar2.keySet());
                    androidx.collection.b bVar3 = new androidx.collection.b();
                    l(bVar3, fragment2.mView);
                    androidx.collection.j.h(bVar3, sharedElementTargetNames2);
                    androidx.collection.j.h(bVar3, bVar.values());
                    o1 o1Var = j1.f2150a;
                    int size2 = bVar.size() - 1;
                    while (size2 >= 0) {
                        String str8 = str6;
                        if (!bVar3.containsKey((String) bVar.valueAt(size2))) {
                            bVar.removeAt(size2);
                        }
                        size2--;
                        str6 = str8;
                    }
                    str3 = str6;
                    m(bVar2, bVar.keySet());
                    m(bVar3, bVar.values());
                    if (bVar.isEmpty()) {
                        arrayList10.clear();
                        arrayList11.clear();
                        u1Var10 = u1Var5;
                        u1Var11 = u1Var6;
                        map2 = map4;
                        view2 = view2;
                        rect = rect2;
                        q1Var = q1Var2;
                        obj3 = null;
                    } else {
                        if (z2) {
                            fragment3.getEnterTransitionCallback();
                        } else {
                            fragment2.getEnterTransitionCallback();
                        }
                        y0.y.a(viewGroup, new g(u1Var6, u1Var5, z2, bVar3));
                        Iterator<Object> it10 = bVar2.values().iterator();
                        while (it10.hasNext()) {
                            k(arrayList10, (View) it10.next());
                        }
                        if (sharedElementSourceNames.isEmpty()) {
                            q1Var = q1Var2;
                        } else {
                            View view6 = (View) bVar2.get(sharedElementSourceNames.get(0));
                            q1Var = q1Var2;
                            q1Var.m(view6, objR);
                            view5 = view6;
                        }
                        Iterator<Object> it11 = bVar3.values().iterator();
                        while (it11.hasNext()) {
                            k(arrayList11, (View) it11.next());
                        }
                        if (sharedElementTargetNames2.isEmpty() || (view3 = (View) bVar3.get(sharedElementTargetNames2.get(0))) == null) {
                            rect = rect2;
                        } else {
                            rect = rect2;
                            y0.y.a(viewGroup, new h(q1Var, view3, rect));
                            z9 = true;
                        }
                        q1Var.p(objR, view2, arrayList10);
                        q1Var.l(objR, null, null, objR, arrayList11);
                        Boolean bool = Boolean.TRUE;
                        map2 = map4;
                        map2.put(u1Var5, bool);
                        map2.put(u1Var6, bool);
                        u1Var10 = u1Var5;
                        u1Var11 = u1Var6;
                        obj3 = objR;
                    }
                }
                view4 = view2;
                map3 = map2;
                it6 = it7;
                arrayList7 = arrayList3;
                str6 = str3;
            }
            ArrayList<l> arrayList13 = arrayList7;
            String str9 = str6;
            map = map3;
            View view7 = view4;
            ArrayList arrayList14 = new ArrayList();
            Iterator it12 = arrayList13.iterator();
            Object objJ = null;
            Object objJ2 = null;
            while (it12.hasNext()) {
                Iterator it13 = it12;
                l lVar3 = (l) it12.next();
                boolean zB = lVar3.b();
                u1 u1Var12 = u1Var5;
                u1 u1Var13 = lVar3.f2152a;
                if (zB) {
                    map.put(u1Var13, Boolean.FALSE);
                    lVar3.a();
                    view7 = view7;
                    u1Var10 = u1Var10;
                    u1Var4 = u1Var6;
                    view = view5;
                } else {
                    Object objF = q1Var.f(lVar3.f2157c);
                    u1Var4 = u1Var6;
                    Object obj5 = obj3;
                    boolean z10 = obj5 != null && (u1Var13 == u1Var10 || u1Var13 == u1Var11);
                    if (objF == null) {
                        if (!z10) {
                            map.put(u1Var13, Boolean.FALSE);
                            lVar3.a();
                        }
                        view7 = view7;
                        u1Var10 = u1Var10;
                        obj3 = obj5;
                        view = view5;
                    } else {
                        obj3 = obj5;
                        ArrayList arrayList15 = new ArrayList();
                        Object obj6 = objJ2;
                        k(arrayList15, u1Var13.f2210c.mView);
                        if (z10) {
                            if (u1Var13 == u1Var10) {
                                arrayList15.removeAll(arrayList10);
                            } else {
                                arrayList15.removeAll(arrayList11);
                            }
                        }
                        if (arrayList15.isEmpty()) {
                            q1Var.a(view7, objF);
                        } else {
                            q1Var.b(objF, arrayList15);
                            q1Var.l(objF, objF, arrayList15, null, null);
                            if (u1Var13.f2208a == 3) {
                                arrayList2.remove(u1Var13);
                                q1Var.k(objF, u1Var13.f2210c.mView, arrayList15);
                                y0.y.a(viewGroup, new i(0, this, arrayList15));
                            }
                            if (u1Var13.f2208a == 2) {
                                arrayList14.addAll(arrayList15);
                                if (z9) {
                                    q1Var.n(objF, rect);
                                }
                                view = view5;
                            } else {
                                view = view5;
                                q1Var.m(view, objF);
                            }
                            map.put(u1Var13, Boolean.TRUE);
                            if (lVar3.f2158d) {
                                objJ = q1Var.j(objJ, objF);
                                objJ2 = obj6;
                            } else {
                                objJ2 = q1Var.j(obj6, objF);
                            }
                        }
                        if (u1Var13.f2208a == 2) {
                            arrayList14.addAll(arrayList15);
                            if (z9) {
                                q1Var.n(objF, rect);
                            }
                            view = view5;
                        } else {
                            view = view5;
                            q1Var.m(view, objF);
                        }
                        map.put(u1Var13, Boolean.TRUE);
                        if (lVar3.f2158d) {
                            objJ = q1Var.j(objJ, objF);
                            objJ2 = obj6;
                        } else {
                            objJ2 = q1Var.j(obj6, objF);
                        }
                    }
                    u1Var11 = u1Var4;
                }
                it12 = it13;
                u1Var10 = u1Var10;
                view5 = view;
                view7 = view7;
                u1Var5 = u1Var12;
                bVar = bVar;
                u1Var6 = u1Var4;
            }
            u1 u1Var14 = u1Var10;
            u1Var = u1Var5;
            u1Var2 = u1Var6;
            Map map5 = bVar;
            Object obj7 = obj3;
            Object objI = q1Var.i(objJ, objJ2, obj7);
            if (objI == null) {
                str = str9;
            } else {
                for (l lVar4 : arrayList13) {
                    if (!lVar4.b()) {
                        u1 u1Var15 = lVar4.f2152a;
                        u1 u1Var16 = u1Var2;
                        boolean z11 = obj7 != null && (u1Var15 == u1Var14 || u1Var15 == u1Var16);
                        if (lVar4.f2157c != null || z11) {
                            WeakHashMap weakHashMap = y0.y0.f25901a;
                            if (y0.n0.c(viewGroup)) {
                                str2 = str9;
                                Fragment fragment4 = u1Var15.f2210c;
                                q1Var.o(objI, lVar4.f2153b, new android.support.v4.media.i(this, lVar4, 5, u1Var15));
                            } else {
                                if (x0.I(2)) {
                                    str2 = str9;
                                    Log.v(str2, "SpecialEffectsController: Container " + viewGroup + " has not been laid out. Completing operation " + u1Var15);
                                } else {
                                    str2 = str9;
                                }
                                lVar4.a();
                            }
                        } else {
                            str2 = str9;
                        }
                        u1Var2 = u1Var16;
                        str9 = str2;
                        u1Var14 = u1Var14;
                    }
                }
                u1 u1Var17 = u1Var2;
                str = str9;
                WeakHashMap weakHashMap2 = y0.y0.f25901a;
                if (y0.n0.c(viewGroup)) {
                    j1.a(4, arrayList14);
                    ArrayList arrayList16 = new ArrayList();
                    int size3 = arrayList11.size();
                    for (int i11 = 0; i11 < size3; i11++) {
                        View view8 = (View) arrayList11.get(i11);
                        WeakHashMap weakHashMap3 = y0.y0.f25901a;
                        arrayList16.add(y0.q0.k(view8));
                        y0.q0.v(view8, null);
                    }
                    if (x0.I(2)) {
                        Log.v(str, ">>>>> Beginning transition <<<<<");
                        Log.v(str, ">>>>> SharedElementFirstOutViews <<<<<");
                        for (Iterator it14 = arrayList10.iterator(); it14.hasNext(); it14 = it14) {
                            View view9 = (View) it14.next();
                            Log.v(str, "View: " + view9 + " Name: " + y0.q0.k(view9));
                        }
                        Log.v(str, ">>>>> SharedElementLastInViews <<<<<");
                        for (Iterator it15 = arrayList11.iterator(); it15.hasNext(); it15 = it15) {
                            View view10 = (View) it15.next();
                            Log.v(str, "View: " + view10 + " Name: " + y0.q0.k(view10));
                        }
                    }
                    q1Var.c(viewGroup, objI);
                    int size4 = arrayList11.size();
                    ArrayList arrayList17 = new ArrayList();
                    int i12 = 0;
                    while (i12 < size4) {
                        View view11 = (View) arrayList10.get(i12);
                        WeakHashMap weakHashMap4 = y0.y0.f25901a;
                        String strK = y0.q0.k(view11);
                        arrayList17.add(strK);
                        if (strK == null) {
                            u1Var3 = u1Var17;
                        } else {
                            u1Var3 = u1Var17;
                            y0.q0.v(view11, null);
                            String str10 = (String) map5.get(strK);
                            for (int i13 = 0; i13 < size4; i13++) {
                                if (str10.equals(arrayList16.get(i13))) {
                                    y0.q0.v((View) arrayList11.get(i13), strK);
                                    break;
                                }
                            }
                        }
                        i12++;
                        u1Var17 = u1Var3;
                    }
                    u1Var2 = u1Var17;
                    y0.y.a(viewGroup, new p1(size4, arrayList11, arrayList16, arrayList10, arrayList17));
                    z3 = false;
                    j1.a(0, arrayList14);
                    q1Var.q(obj7, arrayList10, arrayList11);
                } else {
                    u1Var2 = u1Var17;
                }
            }
            z3 = false;
        }
        boolean zContainsValue = map.containsValue(Boolean.TRUE);
        Context context = viewGroup.getContext();
        ArrayList<j> arrayList18 = new ArrayList();
        boolean z12 = z3;
        for (j jVar : arrayList9) {
            if (jVar.b()) {
                jVar.a();
            } else {
                e0 e0VarC = jVar.c(context);
                if (e0VarC == null) {
                    jVar.a();
                } else {
                    Animator animator = e0VarC.f2085b;
                    if (animator == null) {
                        arrayList18.add(jVar);
                    } else {
                        u1 u1Var18 = jVar.f2152a;
                        Fragment fragment5 = u1Var18.f2210c;
                        if (Boolean.TRUE.equals(map.get(u1Var18))) {
                            if (x0.I(2)) {
                                Log.v(str, "Ignoring Animator set on " + fragment5 + " as this Fragment was involved in a Transition.");
                            }
                            jVar.a();
                        } else {
                            boolean z13 = u1Var18.f2208a == 3 ? true : z3;
                            if (z13) {
                                arrayList4 = arrayList2;
                                arrayList4.remove(u1Var18);
                            } else {
                                arrayList4 = arrayList2;
                            }
                            View view12 = fragment5.mView;
                            viewGroup.startViewTransition(view12);
                            animator.addListener(new d(viewGroup, view12, z13, u1Var18, jVar));
                            animator.setTarget(view12);
                            animator.start();
                            if (x0.I(2)) {
                                Log.v(str, "Animator from operation " + u1Var18 + " has started.");
                            }
                            jVar.f2153b.b(new fe.g(this, animator, u1Var18));
                            arrayList2 = arrayList4;
                            z12 = true;
                        }
                    }
                }
            }
        }
        ArrayList arrayList19 = arrayList2;
        for (j jVar2 : arrayList18) {
            u1 u1Var19 = jVar2.f2152a;
            Fragment fragment6 = u1Var19.f2210c;
            if (zContainsValue) {
                if (x0.I(2)) {
                    Log.v(str, "Ignoring Animation set on " + fragment6 + " as Animations cannot run alongside Transitions.");
                }
                jVar2.a();
            } else if (z12) {
                if (x0.I(2)) {
                    Log.v(str, "Ignoring Animation set on " + fragment6 + " as Animations cannot run alongside Animators.");
                }
                jVar2.a();
            } else {
                View view13 = fragment6.mView;
                e0 e0VarC2 = jVar2.c(context);
                e0VarC2.getClass();
                Animation animation = e0VarC2.f2084a;
                animation.getClass();
                if (u1Var19.f2208a != 1) {
                    view13.startAnimation(animation);
                    jVar2.a();
                } else {
                    viewGroup.startViewTransition(view13);
                    f0 f0Var = new f0(animation, viewGroup, view13);
                    f0Var.setAnimationListener(new f(u1Var19, viewGroup, view13, jVar2));
                    view13.startAnimation(f0Var);
                    if (x0.I(2)) {
                        Log.v(str, "Animation from operation " + u1Var19 + " has started.");
                    }
                }
                jVar2.f2153b.b(new w8.h(this, view13, viewGroup, jVar2, u1Var19, 1));
                zContainsValue = zContainsValue;
                context = context;
            }
        }
        Iterator it16 = arrayList19.iterator();
        while (it16.hasNext()) {
            j((u1) it16.next());
        }
        arrayList19.clear();
        if (x0.I(2)) {
            Log.v(str, "Completed executing operations from " + u1Var + str7 + u1Var2);
        }
    }
}
