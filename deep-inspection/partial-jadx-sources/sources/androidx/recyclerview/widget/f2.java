package androidx.recyclerview.widget;

import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.transition.data.AppTransitionParams;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class f2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f3213a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ArrayList f3214b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f3215c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List f3216d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3217e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f3218f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public e2 f3219g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3220h;

    public f2(RecyclerView recyclerView) {
        this.f3220h = recyclerView;
        ArrayList arrayList = new ArrayList();
        this.f3213a = arrayList;
        this.f3214b = null;
        this.f3215c = new ArrayList();
        this.f3216d = Collections.unmodifiableList(arrayList);
        this.f3217e = 2;
        this.f3218f = 2;
    }

    public static void e(ViewGroup viewGroup, boolean z2) {
        for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = viewGroup.getChildAt(childCount);
            if (childAt instanceof ViewGroup) {
                e((ViewGroup) childAt, true);
            }
        }
        if (z2) {
            if (viewGroup.getVisibility() == 4) {
                viewGroup.setVisibility(0);
                viewGroup.setVisibility(4);
            } else {
                int visibility = viewGroup.getVisibility();
                viewGroup.setVisibility(4);
                viewGroup.setVisibility(visibility);
            }
        }
    }

    public final void a(t2 t2Var, boolean z2) {
        RecyclerView.clearNestedRecyclerViewIfNotNested(t2Var);
        View view = t2Var.itemView;
        RecyclerView recyclerView = this.f3220h;
        v2 v2Var = recyclerView.mAccessibilityDelegate;
        if (v2Var != null) {
            y0.c cVarA = v2Var.a();
            y0.y0.j(view, cVarA instanceof u2 ? (y0.c) ((u2) cVarA).f3478h.remove(view) : null);
        }
        if (z2) {
            if (recyclerView.mRecyclerListener != null) {
                ((v1.m) t2Var).s();
            }
            int size = recyclerView.mRecyclerListeners.size();
            for (int i6 = 0; i6 < size; i6++) {
                ((androidx.picker.widget.u) recyclerView.mRecyclerListeners.get(i6)).getClass();
                ((v1.m) t2Var).s();
            }
            k1 k1Var = recyclerView.mAdapter;
            if (k1Var != null) {
                k1Var.onViewRecycled(t2Var);
            }
            if (recyclerView.mState != null) {
                recyclerView.mViewInfoStore.d(t2Var);
            }
        }
        t2Var.mBindingAdapter = null;
        t2Var.mOwnerRecyclerView = null;
        e2 e2VarC = c();
        e2VarC.getClass();
        int itemViewType = t2Var.getItemViewType();
        ArrayList arrayList = e2VarC.b(itemViewType).f3169a;
        if (((d2) e2VarC.f3195a.get(itemViewType)).f3170b <= arrayList.size()) {
            gi.k.f(t2Var.itemView);
        } else {
            t2Var.resetInternal();
            arrayList.add(t2Var);
        }
    }

    public final int b(int i6) {
        RecyclerView recyclerView = this.f3220h;
        if (i6 >= 0 && i6 < recyclerView.mState.b()) {
            return !recyclerView.mState.f3369g ? i6 : recyclerView.mAdapterHelper.f(i6, 0);
        }
        StringBuilder sbF = androidx.appcompat.widget.b3.f("invalid position ", i6, ". State item count is ");
        sbF.append(recyclerView.mState.b());
        sbF.append(recyclerView.exceptionLabel());
        throw new IndexOutOfBoundsException(sbF.toString());
    }

    public final e2 c() {
        if (this.f3219g == null) {
            this.f3219g = new e2();
            f();
        }
        return this.f3219g;
    }

    public final View d(int i6) {
        return m(Long.MAX_VALUE, i6).itemView;
    }

    public final void f() {
        if (this.f3219g != null) {
            RecyclerView recyclerView = this.f3220h;
            if (recyclerView.mAdapter == null || !recyclerView.isAttachedToWindow()) {
                return;
            }
            e2 e2Var = this.f3219g;
            e2Var.f3197c.add(recyclerView.mAdapter);
        }
    }

    public final void g(k1 k1Var, boolean z2) {
        e2 e2Var = this.f3219g;
        if (e2Var == null) {
            return;
        }
        Set set = e2Var.f3197c;
        set.remove(k1Var);
        if (set.size() != 0 || z2) {
            return;
        }
        int i6 = 0;
        while (true) {
            SparseArray sparseArray = e2Var.f3195a;
            if (i6 >= sparseArray.size()) {
                return;
            }
            ArrayList arrayList = ((d2) sparseArray.get(sparseArray.keyAt(i6))).f3169a;
            for (int i10 = 0; i10 < arrayList.size(); i10++) {
                gi.k.f(((t2) arrayList.get(i10)).itemView);
            }
            i6++;
        }
    }

    public final void h() {
        ArrayList arrayList = this.f3215c;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            i(size);
        }
        arrayList.clear();
        if (RecyclerView.ALLOW_THREAD_GAP_WORK) {
            d0 d0Var = this.f3220h.mPrefetchRegistry;
            int[] iArr = d0Var.f3165c;
            if (iArr != null) {
                Arrays.fill(iArr, -1);
            }
            d0Var.f3166d = 0;
        }
    }

    public final void i(int i6) {
        ArrayList arrayList = this.f3215c;
        a((t2) arrayList.get(i6), true);
        arrayList.remove(i6);
    }

    public final void j(View view) {
        t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(view);
        boolean zIsTmpDetached = childViewHolderInt.isTmpDetached();
        RecyclerView recyclerView = this.f3220h;
        if (zIsTmpDetached) {
            recyclerView.removeDetachedView(view, false);
        }
        if (childViewHolderInt.isScrap()) {
            childViewHolderInt.unScrap();
        } else if (childViewHolderInt.wasReturnedFromScrap()) {
            childViewHolderInt.clearReturnedFromScrapFlag();
        }
        k(childViewHolderInt);
        if (recyclerView.mItemAnimator == null || childViewHolderInt.isRecyclable()) {
            return;
        }
        recyclerView.mItemAnimator.f(childViewHolderInt);
    }

    public final void k(t2 t2Var) {
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        boolean zIsScrap = t2Var.isScrap();
        boolean z11 = false;
        RecyclerView recyclerView = this.f3220h;
        if (zIsScrap || t2Var.itemView.getParent() != null) {
            StringBuilder sb2 = new StringBuilder("Scrapped or attached views may not be recycled. isScrap:");
            sb2.append(t2Var.isScrap());
            sb2.append(" isAttached:");
            sb2.append(t2Var.itemView.getParent() != null);
            sb2.append(recyclerView.exceptionLabel());
            throw new IllegalArgumentException(sb2.toString());
        }
        if (t2Var.isTmpDetached()) {
            StringBuilder sb3 = new StringBuilder("Tmp detached view should be removed from RecyclerView before it can be recycled: ");
            sb3.append(t2Var);
            throw new IllegalArgumentException(android.support.v4.media.e.k(recyclerView, sb3));
        }
        if (t2Var.shouldIgnore()) {
            throw new IllegalArgumentException(android.support.v4.media.e.k(recyclerView, new StringBuilder("Trying to recycle an ignored view holder. You should first call stopIgnoringView(view) before calling recycle.")));
        }
        boolean zDoesTransientStatePreventRecycling = t2Var.doesTransientStatePreventRecycling();
        k1 k1Var = recyclerView.mAdapter;
        if ((k1Var != null && zDoesTransientStatePreventRecycling && k1Var.onFailedToRecycleView(t2Var)) || t2Var.isRecyclable()) {
            if (this.f3218f <= 0 || t2Var.hasAnyOfTheFlags(526)) {
                z2 = false;
            } else {
                ArrayList arrayList = this.f3215c;
                int size = arrayList.size();
                if (size >= this.f3218f && size > 0) {
                    i(0);
                    size--;
                }
                if (RecyclerView.ALLOW_THREAD_GAP_WORK && size > 0) {
                    d0 d0Var = recyclerView.mPrefetchRegistry;
                    int i6 = t2Var.mPosition;
                    if (d0Var.f3165c == null) {
                        z9 = false;
                        break;
                    }
                    int i10 = d0Var.f3166d * 2;
                    int i11 = 0;
                    while (true) {
                        if (i11 >= i10) {
                            z9 = false;
                            break;
                        } else {
                            if (d0Var.f3165c[i11] == i6) {
                                z9 = true;
                                break;
                            }
                            i11 += 2;
                        }
                    }
                    if (!z9) {
                        do {
                            size--;
                            if (size < 0) {
                                break;
                            }
                            int i12 = ((t2) arrayList.get(size)).mPosition;
                            d0 d0Var2 = recyclerView.mPrefetchRegistry;
                            if (d0Var2.f3165c == null) {
                                z10 = false;
                                break;
                                break;
                            }
                            int i13 = d0Var2.f3166d * 2;
                            int i14 = 0;
                            while (true) {
                                if (i14 >= i13) {
                                    z10 = false;
                                    break;
                                } else {
                                    if (d0Var2.f3165c[i14] == i12) {
                                        z10 = true;
                                        break;
                                    }
                                    i14 += 2;
                                }
                            }
                        } while (z10);
                        size++;
                    }
                }
                arrayList.add(size, t2Var);
                z2 = true;
            }
            if (!z2) {
                a(t2Var, true);
                z11 = true;
            }
            z3 = z11;
            z11 = z2;
        } else {
            z3 = false;
        }
        recyclerView.mViewInfoStore.d(t2Var);
        if (z11 || z3 || !zDoesTransientStatePreventRecycling) {
            return;
        }
        gi.k.f(t2Var.itemView);
        t2Var.mBindingAdapter = null;
        t2Var.mOwnerRecyclerView = null;
    }

    public final void l(View view) {
        t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(view);
        boolean zHasAnyOfTheFlags = childViewHolderInt.hasAnyOfTheFlags(12);
        RecyclerView recyclerView = this.f3220h;
        if (!zHasAnyOfTheFlags && childViewHolderInt.isUpdated() && !recyclerView.canReuseUpdatedViewHolder(childViewHolderInt)) {
            if (this.f3214b == null) {
                this.f3214b = new ArrayList();
            }
            childViewHolderInt.setScrapContainer(this, true);
            this.f3214b.add(childViewHolderInt);
            return;
        }
        if (childViewHolderInt.isInvalid() && !childViewHolderInt.isRemoved() && !recyclerView.mAdapter.hasStableIds()) {
            throw new IllegalArgumentException(android.support.v4.media.e.k(recyclerView, new StringBuilder("Called scrap view with an invalid view. Invalid views cannot be reused from scrap, they should rebound from recycler pool.")));
        }
        childViewHolderInt.setScrapContainer(this, false);
        this.f3213a.add(childViewHolderInt);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01a6  */
    /* JADX WARN: Code duplicated, block: B:102:0x01ac  */
    /* JADX WARN: Code duplicated, block: B:103:0x01b1  */
    /* JADX WARN: Code duplicated, block: B:105:0x01b5  */
    /* JADX WARN: Code duplicated, block: B:120:0x01f0  */
    /* JADX WARN: Code duplicated, block: B:122:0x01fa  */
    /* JADX WARN: Code duplicated, block: B:123:0x0203  */
    /* JADX WARN: Code duplicated, block: B:125:0x0209  */
    /* JADX WARN: Code duplicated, block: B:127:0x0211  */
    /* JADX WARN: Code duplicated, block: B:132:0x022b  */
    /* JADX WARN: Code duplicated, block: B:189:0x035d A[EDGE_INSN: B:189:0x035d->B:190:0x035e BREAK  A[LOOP:6: B:174:0x02f5->B:188:0x035a]] */
    /* JADX WARN: Code duplicated, block: B:229:0x0412  */
    /* JADX WARN: Code duplicated, block: B:235:0x0437  */
    /* JADX WARN: Code duplicated, block: B:237:0x043d  */
    /* JADX WARN: Code duplicated, block: B:241:0x0449  */
    /* JADX WARN: Code duplicated, block: B:243:0x0465  */
    /* JADX WARN: Code duplicated, block: B:245:0x0473  */
    /* JADX WARN: Code duplicated, block: B:249:0x047b  */
    /* JADX WARN: Code duplicated, block: B:251:0x047e  */
    /* JADX WARN: Code duplicated, block: B:255:0x04a0  */
    /* JADX WARN: Code duplicated, block: B:258:0x04b0  */
    /* JADX WARN: Code duplicated, block: B:260:0x04ba  */
    /* JADX WARN: Code duplicated, block: B:261:0x04bf  */
    /* JADX WARN: Code duplicated, block: B:264:0x04c4  */
    /* JADX WARN: Code duplicated, block: B:267:0x04db  */
    /* JADX WARN: Code duplicated, block: B:270:0x04e8  */
    /* JADX WARN: Code duplicated, block: B:272:0x04ec  */
    /* JADX WARN: Code duplicated, block: B:273:0x04f1  */
    /* JADX WARN: Code duplicated, block: B:275:0x04f8 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:278:0x0504  */
    /* JADX WARN: Code duplicated, block: B:281:0x050b  */
    /* JADX WARN: Code duplicated, block: B:285:0x0516  */
    /* JADX WARN: Code duplicated, block: B:286:0x0522  */
    /* JADX WARN: Code duplicated, block: B:288:0x0528  */
    /* JADX WARN: Code duplicated, block: B:289:0x0534  */
    /* JADX WARN: Code duplicated, block: B:292:0x053b A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:304:0x00c3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:310:0x00f3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:314:0x01a3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:35:0x0081 A[EDGE_INSN: B:35:0x0081->B:36:0x0082 BREAK  A[LOOP:0: B:14:0x0025->B:20:0x003f]] */
    /* JADX WARN: Code duplicated, block: B:42:0x008f  */
    /* JADX WARN: Code duplicated, block: B:44:0x0096  */
    /* JADX WARN: Code duplicated, block: B:59:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:69:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:71:0x0106  */
    /* JADX WARN: Code duplicated, block: B:73:0x010e  */
    /* JADX WARN: Code duplicated, block: B:76:0x0121  */
    /* JADX WARN: Code duplicated, block: B:78:0x0129  */
    /* JADX WARN: Code duplicated, block: B:79:0x012b  */
    /* JADX WARN: Code duplicated, block: B:81:0x0132 A[EDGE_INSN: B:81:0x0132->B:99:0x01a4 BREAK  A[LOOP:1: B:43:0x0094->B:56:0x00c0]] */
    /* JADX WARN: Code duplicated, block: B:82:0x0140  */
    /* JADX WARN: Code duplicated, block: B:84:0x0154  */
    /* JADX WARN: Code duplicated, block: B:86:0x0168  */
    /* JADX WARN: Code duplicated, block: B:88:0x017c  */
    /* JADX WARN: Code duplicated, block: B:90:0x0183  */
    /* JADX WARN: Instruction removed from duplicated block: B:84:0x0154, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:86:0x0168, please report this as an issue */
    public final t2 m(long j10, int i6) {
        t2 t2VarCreateViewHolder;
        boolean z2;
        ArrayList arrayList;
        ArrayList arrayList2;
        y0.c cVar;
        int itemViewType;
        long nanoTime;
        long j11;
        boolean z3;
        boolean z9;
        View view;
        boolean z10;
        y0.c cVarA;
        u2 u2Var;
        View.AccessibilityDelegate accessibilityDelegateA;
        long j12;
        boolean z11;
        ViewGroup.LayoutParams layoutParams;
        y1 y1Var;
        int iF;
        RecyclerView recyclerViewFindNestedRecyclerView;
        t2 t2Var;
        int size;
        int i10;
        j jVar;
        ArrayList arrayList3;
        int size2;
        int i11;
        View view2;
        int size3;
        int i12;
        t2 t2Var2;
        j jVar2;
        int iIndexOfChild;
        i iVar;
        j jVar3;
        int iIndexOfChild2;
        int iB;
        i iVar2;
        t2 childViewHolderInt;
        int i13;
        boolean z12;
        int size4;
        int iF2;
        RecyclerView recyclerView = this.f3220h;
        if (i6 < 0 || i6 >= recyclerView.mState.b()) {
            StringBuilder sbS = android.support.v4.media.e.s("Invalid item position ", i6, "(", i6, "). Item count:");
            sbS.append(recyclerView.mState.b());
            sbS.append(recyclerView.exceptionLabel());
            throw new IndexOutOfBoundsException(sbS.toString());
        }
        boolean z13 = false;
        if (recyclerView.mState.f3369g) {
            ArrayList arrayList4 = this.f3214b;
            if (arrayList4 == null || (size4 = arrayList4.size()) == 0) {
                t2VarCreateViewHolder = null;
                break;
            }
            int i14 = 0;
            while (true) {
                if (i14 < size4) {
                    t2VarCreateViewHolder = (t2) this.f3214b.get(i14);
                    if (!t2VarCreateViewHolder.wasReturnedFromScrap() && t2VarCreateViewHolder.getLayoutPosition() == i6) {
                        t2VarCreateViewHolder.addFlags(32);
                        break;
                    }
                    i14++;
                } else {
                    if (!recyclerView.mAdapter.hasStableIds() || (iF2 = recyclerView.mAdapterHelper.f(i6, 0)) <= 0 || iF2 >= recyclerView.mAdapter.getItemCount()) {
                        t2VarCreateViewHolder = null;
                        break;
                    }
                    long itemId = recyclerView.mAdapter.getItemId(iF2);
                    int i15 = 0;
                    while (true) {
                        if (i15 >= size4) {
                            t2VarCreateViewHolder = null;
                            break;
                        }
                        t2 t2Var3 = (t2) this.f3214b.get(i15);
                        if (!t2Var3.wasReturnedFromScrap() && t2Var3.getItemId() == itemId) {
                            t2Var3.addFlags(32);
                            t2VarCreateViewHolder = t2Var3;
                            break;
                        }
                        i15++;
                    }
                }
            }
            z2 = t2VarCreateViewHolder != null;
            arrayList = this.f3215c;
            arrayList2 = this.f3213a;
            if (t2VarCreateViewHolder == null) {
                size = arrayList2.size();
                i10 = 0;
                while (true) {
                    if (i10 >= size) {
                        jVar = recyclerView.mChildHelper;
                        arrayList3 = jVar.f3258c;
                        size2 = arrayList3.size();
                        i11 = 0;
                        while (true) {
                            if (i11 < size2) {
                                view2 = null;
                                break;
                            }
                            view2 = (View) arrayList3.get(i11);
                            jVar.f3256a.getClass();
                            childViewHolderInt = RecyclerView.getChildViewHolderInt(view2);
                            if (childViewHolderInt.getLayoutPosition() != i6 && !childViewHolderInt.isInvalid() && !childViewHolderInt.isRemoved()) {
                                break;
                            }
                            i11++;
                        }
                        if (view2 != null) {
                            t2VarCreateViewHolder = RecyclerView.getChildViewHolderInt(view2);
                            jVar2 = recyclerView.mChildHelper;
                            iIndexOfChild = jVar2.f3256a.f3157a.indexOfChild(view2);
                            if (iIndexOfChild >= 0) {
                                throw new IllegalArgumentException("view is not a child, cannot hide " + view2);
                            }
                            iVar = jVar2.f3257b;
                            if (iVar.d(iIndexOfChild)) {
                                throw new RuntimeException("trying to unhide a view that was not hidden" + view2);
                            }
                            iVar.a(iIndexOfChild);
                            jVar2.k(view2);
                            jVar3 = recyclerView.mChildHelper;
                            iIndexOfChild2 = jVar3.f3256a.f3157a.indexOfChild(view2);
                            if (iIndexOfChild2 == -1) {
                                iB = -1;
                            } else {
                                iVar2 = jVar3.f3257b;
                                if (iVar2.d(iIndexOfChild2)) {
                                    iB = -1;
                                } else {
                                    iB = iIndexOfChild2 - iVar2.b(iIndexOfChild2);
                                }
                            }
                            if (iB != -1) {
                                StringBuilder sb2 = new StringBuilder("layout index should not be -1 after unhiding a view:");
                                sb2.append(t2VarCreateViewHolder);
                                throw new IllegalStateException(android.support.v4.media.e.k(recyclerView, sb2));
                            }
                            recyclerView.mChildHelper.c(iB);
                            l(view2);
                            t2VarCreateViewHolder.addFlags(8224);
                            break;
                        }
                        size3 = arrayList.size();
                        i12 = 0;
                        while (true) {
                            if (i12 < size3) {
                                t2VarCreateViewHolder = null;
                                break;
                            }
                            t2Var2 = (t2) arrayList.get(i12);
                            if (t2Var2.isInvalid() && t2Var2.getLayoutPosition() == i6 && !t2Var2.isAttachedToTransitionOverlay()) {
                                arrayList.remove(i12);
                            } else {
                                i12++;
                            }
                        }
                    } else {
                        t2Var2 = (t2) arrayList2.get(i10);
                        if (!t2Var2.wasReturnedFromScrap() || t2Var2.getLayoutPosition() != i6 || t2Var2.isInvalid() || (!recyclerView.mState.f3369g && t2Var2.isRemoved())) {
                            i10++;
                        } else {
                            t2Var2.addFlags(32);
                        }
                    }
                    t2VarCreateViewHolder = t2Var2;
                    break;
                }
                if (t2VarCreateViewHolder != null) {
                    if (t2VarCreateViewHolder.isRemoved()) {
                        z12 = recyclerView.mState.f3369g;
                    } else {
                        i13 = t2VarCreateViewHolder.mPosition;
                        if (i13 >= 0 || i13 >= recyclerView.mAdapter.getItemCount()) {
                            StringBuilder sb3 = new StringBuilder("Inconsistency detected. Invalid view holder adapter position");
                            sb3.append(t2VarCreateViewHolder);
                            throw new IndexOutOfBoundsException(android.support.v4.media.e.k(recyclerView, sb3));
                        }
                        z12 = (recyclerView.mState.f3369g || recyclerView.mAdapter.getItemViewType(t2VarCreateViewHolder.mPosition) == t2VarCreateViewHolder.getItemViewType()) && (!recyclerView.mAdapter.hasStableIds() || t2VarCreateViewHolder.getItemId() == recyclerView.mAdapter.getItemId(t2VarCreateViewHolder.mPosition));
                    }
                    if (z12) {
                        z2 = true;
                    } else {
                        t2VarCreateViewHolder.addFlags(4);
                        if (t2VarCreateViewHolder.isScrap()) {
                            recyclerView.removeDetachedView(t2VarCreateViewHolder.itemView, false);
                            t2VarCreateViewHolder.unScrap();
                        } else if (t2VarCreateViewHolder.wasReturnedFromScrap()) {
                            t2VarCreateViewHolder.clearReturnedFromScrapFlag();
                        }
                        k(t2VarCreateViewHolder);
                        t2VarCreateViewHolder = null;
                    }
                }
            }
            if (t2VarCreateViewHolder == null) {
                iF = recyclerView.mAdapterHelper.f(i6, 0);
                if (iF >= 0 || iF >= recyclerView.mAdapter.getItemCount()) {
                    StringBuilder sbS2 = android.support.v4.media.e.s("Inconsistency detected. Invalid item position ", i6, "(offset:", iF, ").state:");
                    sbS2.append(recyclerView.mState.b());
                    sbS2.append(recyclerView.exceptionLabel());
                    throw new IndexOutOfBoundsException(sbS2.toString());
                }
                int itemViewType2 = recyclerView.mAdapter.getItemViewType(iF);
                if (recyclerView.mAdapter.hasStableIds()) {
                    long itemId2 = recyclerView.mAdapter.getItemId(iF);
                    int size5 = arrayList2.size() - 1;
                    while (true) {
                        if (size5 < 0) {
                            int size6 = arrayList.size() - 1;
                            while (true) {
                                if (size6 >= 0) {
                                    t2VarCreateViewHolder = (t2) arrayList.get(size6);
                                    if (t2VarCreateViewHolder.getItemId() != itemId2 || t2VarCreateViewHolder.isAttachedToTransitionOverlay()) {
                                        size6--;
                                    } else {
                                        if (itemViewType2 == t2VarCreateViewHolder.getItemViewType()) {
                                            arrayList.remove(size6);
                                            break;
                                        }
                                        i(size6);
                                    }
                                }
                                t2VarCreateViewHolder = null;
                                break;
                            }
                        }
                        t2 t2Var4 = (t2) arrayList2.get(size5);
                        if (t2Var4.getItemId() == itemId2 && !t2Var4.wasReturnedFromScrap()) {
                            if (itemViewType2 == t2Var4.getItemViewType()) {
                                t2Var4.addFlags(32);
                                if (t2Var4.isRemoved() && !recyclerView.mState.f3369g) {
                                    t2Var4.setFlags(2, 14);
                                }
                                t2VarCreateViewHolder = t2Var4;
                                break;
                            }
                            arrayList2.remove(size5);
                            recyclerView.removeDetachedView(t2Var4.itemView, false);
                            t2 childViewHolderInt2 = RecyclerView.getChildViewHolderInt(t2Var4.itemView);
                            childViewHolderInt2.mScrapContainer = null;
                            childViewHolderInt2.mInChangeScrap = false;
                            childViewHolderInt2.clearReturnedFromScrapFlag();
                            k(childViewHolderInt2);
                        }
                        size5--;
                    }
                    if (t2VarCreateViewHolder != null) {
                        t2VarCreateViewHolder.mPosition = iF;
                        z2 = true;
                    }
                }
                if (t2VarCreateViewHolder == null) {
                    SparseArray sparseArray = c().f3195a;
                    d2 d2Var = (d2) sparseArray.get(itemViewType2);
                    if (d2Var == null) {
                        t2Var = null;
                        break;
                    }
                    ArrayList arrayList5 = d2Var.f3169a;
                    if (arrayList5.isEmpty()) {
                        t2Var = null;
                        break;
                    }
                    int size7 = arrayList5.size() - 1;
                    while (true) {
                        if (size7 < 0) {
                            t2Var = null;
                            break;
                        }
                        if (arrayList5.get(size7) != null) {
                            if (!((t2) arrayList5.get(size7)).isAttachedToTransitionOverlay()) {
                                t2Var = (t2) arrayList5.remove(size7);
                                break;
                            }
                        } else {
                            StringBuilder sbF = androidx.appcompat.widget.b3.f("ViewHolder object null when getRecycledView is in progress. pos= ", size7, " size=");
                            sbF.append(arrayList5.size());
                            sbF.append(" max= ");
                            sbF.append(d2Var.f3170b);
                            sbF.append(" holder= ");
                            int size8 = 0;
                            for (int i16 = 0; i16 < sparseArray.size(); i16++) {
                                ArrayList arrayList6 = ((d2) sparseArray.valueAt(i16)).f3169a;
                                if (arrayList6 != null) {
                                    size8 += arrayList6.size();
                                }
                            }
                            sbF.append(size8);
                            sbF.append(" scrapHeap= ");
                            sbF.append(arrayList5);
                            Log.e("SeslRecyclerView", sbF.toString());
                        }
                        size7--;
                    }
                    if (t2Var != null) {
                        t2Var.resetInternal();
                        if (RecyclerView.FORCE_INVALIDATE_DISPLAY_LIST) {
                            View view3 = t2Var.itemView;
                            if (view3 instanceof ViewGroup) {
                                e((ViewGroup) view3, false);
                            }
                        }
                    }
                    t2VarCreateViewHolder = t2Var;
                }
                if (t2VarCreateViewHolder == null) {
                    long nanoTime2 = recyclerView.getNanoTime();
                    if (j10 != Long.MAX_VALUE) {
                        long j13 = this.f3219g.b(itemViewType2).f3171c;
                        if (!(j13 == 0 || j13 + nanoTime2 < j10)) {
                            return null;
                        }
                    }
                    t2VarCreateViewHolder = recyclerView.mAdapter.createViewHolder(recyclerView, itemViewType2);
                    if (RecyclerView.ALLOW_THREAD_GAP_WORK && (recyclerViewFindNestedRecyclerView = RecyclerView.findNestedRecyclerView(t2VarCreateViewHolder.itemView)) != null) {
                        t2VarCreateViewHolder.mNestedRecyclerView = new WeakReference<>(recyclerViewFindNestedRecyclerView);
                    }
                    long nanoTime3 = recyclerView.getNanoTime() - nanoTime2;
                    d2 d2VarB = this.f3219g.b(itemViewType2);
                    long j14 = d2VarB.f3171c;
                    if (j14 != 0) {
                        nanoTime3 = (nanoTime3 / 4) + ((j14 / 4) * 3);
                    }
                    d2VarB.f3171c = nanoTime3;
                }
            }
            if (z2 && !recyclerView.mState.f3369g && t2VarCreateViewHolder.hasAnyOfTheFlags(AppTransitionParams.TransitionParams.FLAG_CROP)) {
                t2VarCreateViewHolder.setFlags(0, AppTransitionParams.TransitionParams.FLAG_CROP);
                if (recyclerView.mState.f3372j) {
                    t1.b(t2VarCreateViewHolder);
                    t1 t1Var = recyclerView.mItemAnimator;
                    t2VarCreateViewHolder.getUnmodifiedPayloads();
                    t1Var.getClass();
                    s1 s1Var = new s1();
                    s1Var.a(t2VarCreateViewHolder);
                    recyclerView.recordAnimationInfoIfBouncedHiddenView(t2VarCreateViewHolder, s1Var);
                }
            }
            if (recyclerView.mState.f3369g || !t2VarCreateViewHolder.isBound()) {
                if (t2VarCreateViewHolder.isBound() || t2VarCreateViewHolder.needsUpdate() || t2VarCreateViewHolder.isInvalid()) {
                    int iF3 = recyclerView.mAdapterHelper.f(i6, 0);
                    cVar = null;
                    t2VarCreateViewHolder.mBindingAdapter = null;
                    t2VarCreateViewHolder.mOwnerRecyclerView = recyclerView;
                    itemViewType = t2VarCreateViewHolder.getItemViewType();
                    long nanoTime4 = recyclerView.getNanoTime();
                    if (j10 != Long.MAX_VALUE) {
                        j12 = this.f3219g.b(itemViewType).f3172d;
                        if (j12 != 0 || j12 + nanoTime4 < j10) {
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                        if (!z11) {
                        }
                    }
                    recyclerView.mAdapter.bindViewHolder(t2VarCreateViewHolder, iF3);
                    nanoTime = recyclerView.getNanoTime() - nanoTime4;
                    d2 d2VarB2 = this.f3219g.b(t2VarCreateViewHolder.getItemViewType());
                    j11 = d2VarB2.f3172d;
                    if (j11 != 0) {
                        nanoTime = (nanoTime / 4) + ((j11 / 4) * 3);
                    }
                    d2VarB2.f3172d = nanoTime;
                    if (recyclerView.isAccessibilityEnabled()) {
                        view = t2VarCreateViewHolder.itemView;
                        WeakHashMap weakHashMap = y0.y0.f25901a;
                        if (y0.k0.c(view) == 0) {
                            z10 = true;
                            y0.k0.s(view, 1);
                        } else {
                            z10 = true;
                        }
                        if (recyclerView.mAccessibilityDelegate == null) {
                            recyclerView.setAccessibilityDelegateCompat(new v2(recyclerView));
                            Log.d("SeslRecyclerView", "attachAccessibilityDelegate: mAccessibilityDelegate is null, so re create");
                        }
                        cVarA = recyclerView.mAccessibilityDelegate.a();
                        if (cVarA instanceof u2) {
                            u2Var = (u2) cVarA;
                            u2Var.getClass();
                            accessibilityDelegateA = y0.v0.a(view);
                            if (accessibilityDelegateA != null) {
                                if (accessibilityDelegateA instanceof y0.a) {
                                    cVar = ((y0.a) accessibilityDelegateA).f25820a;
                                } else {
                                    cVar = new y0.c(accessibilityDelegateA);
                                }
                            }
                            if (cVar != null && cVar != u2Var) {
                                u2Var.f3478h.put(view, cVar);
                            }
                        }
                        y0.y0.j(view, cVarA);
                        z3 = z10;
                    } else {
                        z3 = true;
                    }
                    if (recyclerView.mState.f3369g) {
                        t2VarCreateViewHolder.mPreLayoutPosition = i6;
                    }
                    z9 = z3;
                }
                layoutParams = t2VarCreateViewHolder.itemView.getLayoutParams();
                if (layoutParams == null) {
                    y1Var = (y1) recyclerView.generateDefaultLayoutParams();
                    t2VarCreateViewHolder.itemView.setLayoutParams(y1Var);
                } else if (recyclerView.checkLayoutParams(layoutParams)) {
                    y1Var = (y1) layoutParams;
                } else {
                    y1Var = (y1) recyclerView.generateLayoutParams(layoutParams);
                    t2VarCreateViewHolder.itemView.setLayoutParams(y1Var);
                }
                y1Var.f3552e = t2VarCreateViewHolder;
                if (z2 && z3) {
                    z13 = z9;
                }
                y1Var.f3555j = z13;
                return t2VarCreateViewHolder;
            }
            t2VarCreateViewHolder.mPreLayoutPosition = i6;
            z9 = true;
            z3 = false;
            layoutParams = t2VarCreateViewHolder.itemView.getLayoutParams();
            if (layoutParams == null) {
                y1Var = (y1) recyclerView.generateDefaultLayoutParams();
                t2VarCreateViewHolder.itemView.setLayoutParams(y1Var);
            } else if (recyclerView.checkLayoutParams(layoutParams)) {
                y1Var = (y1) recyclerView.generateLayoutParams(layoutParams);
                t2VarCreateViewHolder.itemView.setLayoutParams(y1Var);
            } else {
                y1Var = (y1) layoutParams;
            }
            y1Var.f3552e = t2VarCreateViewHolder;
            if (z2) {
                z13 = z9;
            }
            y1Var.f3555j = z13;
            return t2VarCreateViewHolder;
        }
        t2VarCreateViewHolder = null;
        arrayList = this.f3215c;
        arrayList2 = this.f3213a;
        if (t2VarCreateViewHolder == null) {
            size = arrayList2.size();
            i10 = 0;
            while (true) {
                if (i10 >= size) {
                    t2Var2 = (t2) arrayList2.get(i10);
                    if (t2Var2.wasReturnedFromScrap()) {
                    }
                    i10++;
                } else {
                    jVar = recyclerView.mChildHelper;
                    arrayList3 = jVar.f3258c;
                    size2 = arrayList3.size();
                    i11 = 0;
                    while (true) {
                        if (i11 < size2) {
                            view2 = null;
                            break;
                        }
                        view2 = (View) arrayList3.get(i11);
                        jVar.f3256a.getClass();
                        childViewHolderInt = RecyclerView.getChildViewHolderInt(view2);
                        if (childViewHolderInt.getLayoutPosition() != i6) {
                        }
                        i11++;
                    }
                    if (view2 != null) {
                        t2VarCreateViewHolder = RecyclerView.getChildViewHolderInt(view2);
                        jVar2 = recyclerView.mChildHelper;
                        iIndexOfChild = jVar2.f3256a.f3157a.indexOfChild(view2);
                        if (iIndexOfChild >= 0) {
                            throw new IllegalArgumentException("view is not a child, cannot hide " + view2);
                        }
                        iVar = jVar2.f3257b;
                        if (iVar.d(iIndexOfChild)) {
                            throw new RuntimeException("trying to unhide a view that was not hidden" + view2);
                        }
                        iVar.a(iIndexOfChild);
                        jVar2.k(view2);
                        jVar3 = recyclerView.mChildHelper;
                        iIndexOfChild2 = jVar3.f3256a.f3157a.indexOfChild(view2);
                        if (iIndexOfChild2 == -1) {
                            iB = -1;
                        } else {
                            iVar2 = jVar3.f3257b;
                            if (iVar2.d(iIndexOfChild2)) {
                                iB = -1;
                            } else {
                                iB = iIndexOfChild2 - iVar2.b(iIndexOfChild2);
                            }
                        }
                        if (iB != -1) {
                            StringBuilder sb4 = new StringBuilder("layout index should not be -1 after unhiding a view:");
                            sb4.append(t2VarCreateViewHolder);
                            throw new IllegalStateException(android.support.v4.media.e.k(recyclerView, sb4));
                        }
                        recyclerView.mChildHelper.c(iB);
                        l(view2);
                        t2VarCreateViewHolder.addFlags(8224);
                        break;
                    }
                    size3 = arrayList.size();
                    i12 = 0;
                    while (true) {
                        if (i12 < size3) {
                            t2VarCreateViewHolder = null;
                            break;
                        }
                        t2Var2 = (t2) arrayList.get(i12);
                        if (t2Var2.isInvalid()) {
                        }
                        i12++;
                    }
                    if (t2VarCreateViewHolder != null) {
                        if (t2VarCreateViewHolder.isRemoved()) {
                            i13 = t2VarCreateViewHolder.mPosition;
                            if (i13 >= 0) {
                            }
                            StringBuilder sb5 = new StringBuilder("Inconsistency detected. Invalid view holder adapter position");
                            sb5.append(t2VarCreateViewHolder);
                            throw new IndexOutOfBoundsException(android.support.v4.media.e.k(recyclerView, sb5));
                        }
                        z12 = recyclerView.mState.f3369g;
                        if (z12) {
                            t2VarCreateViewHolder.addFlags(4);
                            if (t2VarCreateViewHolder.isScrap()) {
                                recyclerView.removeDetachedView(t2VarCreateViewHolder.itemView, false);
                                t2VarCreateViewHolder.unScrap();
                            } else if (t2VarCreateViewHolder.wasReturnedFromScrap()) {
                                t2VarCreateViewHolder.clearReturnedFromScrapFlag();
                            }
                            k(t2VarCreateViewHolder);
                            t2VarCreateViewHolder = null;
                        } else {
                            z2 = true;
                        }
                    }
                }
                t2VarCreateViewHolder = t2Var2;
                if (t2VarCreateViewHolder != null) {
                    if (t2VarCreateViewHolder.isRemoved()) {
                        i13 = t2VarCreateViewHolder.mPosition;
                        if (i13 >= 0) {
                        }
                        StringBuilder sb6 = new StringBuilder("Inconsistency detected. Invalid view holder adapter position");
                        sb6.append(t2VarCreateViewHolder);
                        throw new IndexOutOfBoundsException(android.support.v4.media.e.k(recyclerView, sb6));
                    }
                    z12 = recyclerView.mState.f3369g;
                    if (z12) {
                        t2VarCreateViewHolder.addFlags(4);
                        if (t2VarCreateViewHolder.isScrap()) {
                            recyclerView.removeDetachedView(t2VarCreateViewHolder.itemView, false);
                            t2VarCreateViewHolder.unScrap();
                        } else if (t2VarCreateViewHolder.wasReturnedFromScrap()) {
                            t2VarCreateViewHolder.clearReturnedFromScrapFlag();
                        }
                        k(t2VarCreateViewHolder);
                        t2VarCreateViewHolder = null;
                    } else {
                        z2 = true;
                    }
                }
            }
        }
        if (t2VarCreateViewHolder == null) {
            iF = recyclerView.mAdapterHelper.f(i6, 0);
            if (iF >= 0) {
            }
            StringBuilder sbS3 = android.support.v4.media.e.s("Inconsistency detected. Invalid item position ", i6, "(offset:", iF, ").state:");
            sbS3.append(recyclerView.mState.b());
            sbS3.append(recyclerView.exceptionLabel());
            throw new IndexOutOfBoundsException(sbS3.toString());
        }
        if (z2) {
            t2VarCreateViewHolder.setFlags(0, AppTransitionParams.TransitionParams.FLAG_CROP);
            if (recyclerView.mState.f3372j) {
                t1.b(t2VarCreateViewHolder);
                t1 t1Var2 = recyclerView.mItemAnimator;
                t2VarCreateViewHolder.getUnmodifiedPayloads();
                t1Var2.getClass();
                s1 s1Var2 = new s1();
                s1Var2.a(t2VarCreateViewHolder);
                recyclerView.recordAnimationInfoIfBouncedHiddenView(t2VarCreateViewHolder, s1Var2);
            }
        }
        if (recyclerView.mState.f3369g) {
            if (t2VarCreateViewHolder.isBound()) {
                int iF4 = recyclerView.mAdapterHelper.f(i6, 0);
                cVar = null;
                t2VarCreateViewHolder.mBindingAdapter = null;
                t2VarCreateViewHolder.mOwnerRecyclerView = recyclerView;
                itemViewType = t2VarCreateViewHolder.getItemViewType();
                long nanoTime5 = recyclerView.getNanoTime();
                if (j10 != Long.MAX_VALUE) {
                    j12 = this.f3219g.b(itemViewType).f3172d;
                    if (j12 != 0) {
                        z11 = true;
                    } else {
                        z11 = true;
                    }
                    if (!z11) {
                        z9 = true;
                        z3 = false;
                    }
                }
                recyclerView.mAdapter.bindViewHolder(t2VarCreateViewHolder, iF4);
                nanoTime = recyclerView.getNanoTime() - nanoTime5;
                d2 d2VarB3 = this.f3219g.b(t2VarCreateViewHolder.getItemViewType());
                j11 = d2VarB3.f3172d;
                if (j11 != 0) {
                    nanoTime = (nanoTime / 4) + ((j11 / 4) * 3);
                }
                d2VarB3.f3172d = nanoTime;
                if (recyclerView.isAccessibilityEnabled()) {
                    view = t2VarCreateViewHolder.itemView;
                    WeakHashMap weakHashMap2 = y0.y0.f25901a;
                    if (y0.k0.c(view) == 0) {
                        z10 = true;
                        y0.k0.s(view, 1);
                    } else {
                        z10 = true;
                    }
                    if (recyclerView.mAccessibilityDelegate == null) {
                        recyclerView.setAccessibilityDelegateCompat(new v2(recyclerView));
                        Log.d("SeslRecyclerView", "attachAccessibilityDelegate: mAccessibilityDelegate is null, so re create");
                    }
                    cVarA = recyclerView.mAccessibilityDelegate.a();
                    if (cVarA instanceof u2) {
                        u2Var = (u2) cVarA;
                        u2Var.getClass();
                        accessibilityDelegateA = y0.v0.a(view);
                        if (accessibilityDelegateA != null) {
                            if (accessibilityDelegateA instanceof y0.a) {
                                cVar = ((y0.a) accessibilityDelegateA).f25820a;
                            } else {
                                cVar = new y0.c(accessibilityDelegateA);
                            }
                        }
                        if (cVar != null) {
                            u2Var.f3478h.put(view, cVar);
                        }
                    }
                    y0.y0.j(view, cVarA);
                    z3 = z10;
                } else {
                    z3 = true;
                }
                if (recyclerView.mState.f3369g) {
                    t2VarCreateViewHolder.mPreLayoutPosition = i6;
                }
                z9 = z3;
            } else {
                int iF5 = recyclerView.mAdapterHelper.f(i6, 0);
                cVar = null;
                t2VarCreateViewHolder.mBindingAdapter = null;
                t2VarCreateViewHolder.mOwnerRecyclerView = recyclerView;
                itemViewType = t2VarCreateViewHolder.getItemViewType();
                long nanoTime6 = recyclerView.getNanoTime();
                if (j10 != Long.MAX_VALUE) {
                    j12 = this.f3219g.b(itemViewType).f3172d;
                    if (j12 != 0) {
                        z11 = true;
                    } else {
                        z11 = true;
                    }
                    if (!z11) {
                        z9 = true;
                        z3 = false;
                    }
                }
                recyclerView.mAdapter.bindViewHolder(t2VarCreateViewHolder, iF5);
                nanoTime = recyclerView.getNanoTime() - nanoTime6;
                d2 d2VarB4 = this.f3219g.b(t2VarCreateViewHolder.getItemViewType());
                j11 = d2VarB4.f3172d;
                if (j11 != 0) {
                    nanoTime = (nanoTime / 4) + ((j11 / 4) * 3);
                }
                d2VarB4.f3172d = nanoTime;
                if (recyclerView.isAccessibilityEnabled()) {
                    view = t2VarCreateViewHolder.itemView;
                    WeakHashMap weakHashMap3 = y0.y0.f25901a;
                    if (y0.k0.c(view) == 0) {
                        z10 = true;
                        y0.k0.s(view, 1);
                    } else {
                        z10 = true;
                    }
                    if (recyclerView.mAccessibilityDelegate == null) {
                        recyclerView.setAccessibilityDelegateCompat(new v2(recyclerView));
                        Log.d("SeslRecyclerView", "attachAccessibilityDelegate: mAccessibilityDelegate is null, so re create");
                    }
                    cVarA = recyclerView.mAccessibilityDelegate.a();
                    if (cVarA instanceof u2) {
                        u2Var = (u2) cVarA;
                        u2Var.getClass();
                        accessibilityDelegateA = y0.v0.a(view);
                        if (accessibilityDelegateA != null) {
                            if (accessibilityDelegateA instanceof y0.a) {
                                cVar = ((y0.a) accessibilityDelegateA).f25820a;
                            } else {
                                cVar = new y0.c(accessibilityDelegateA);
                            }
                        }
                        if (cVar != null) {
                            u2Var.f3478h.put(view, cVar);
                        }
                    }
                    y0.y0.j(view, cVarA);
                    z3 = z10;
                } else {
                    z3 = true;
                }
                if (recyclerView.mState.f3369g) {
                    t2VarCreateViewHolder.mPreLayoutPosition = i6;
                }
                z9 = z3;
            }
        } else if (t2VarCreateViewHolder.isBound()) {
            int iF6 = recyclerView.mAdapterHelper.f(i6, 0);
            cVar = null;
            t2VarCreateViewHolder.mBindingAdapter = null;
            t2VarCreateViewHolder.mOwnerRecyclerView = recyclerView;
            itemViewType = t2VarCreateViewHolder.getItemViewType();
            long nanoTime7 = recyclerView.getNanoTime();
            if (j10 != Long.MAX_VALUE) {
                j12 = this.f3219g.b(itemViewType).f3172d;
                if (j12 != 0) {
                    z11 = true;
                } else {
                    z11 = true;
                }
                if (!z11) {
                    z9 = true;
                    z3 = false;
                }
            }
            recyclerView.mAdapter.bindViewHolder(t2VarCreateViewHolder, iF6);
            nanoTime = recyclerView.getNanoTime() - nanoTime7;
            d2 d2VarB5 = this.f3219g.b(t2VarCreateViewHolder.getItemViewType());
            j11 = d2VarB5.f3172d;
            if (j11 != 0) {
                nanoTime = (nanoTime / 4) + ((j11 / 4) * 3);
            }
            d2VarB5.f3172d = nanoTime;
            if (recyclerView.isAccessibilityEnabled()) {
                view = t2VarCreateViewHolder.itemView;
                WeakHashMap weakHashMap4 = y0.y0.f25901a;
                if (y0.k0.c(view) == 0) {
                    z10 = true;
                    y0.k0.s(view, 1);
                } else {
                    z10 = true;
                }
                if (recyclerView.mAccessibilityDelegate == null) {
                    recyclerView.setAccessibilityDelegateCompat(new v2(recyclerView));
                    Log.d("SeslRecyclerView", "attachAccessibilityDelegate: mAccessibilityDelegate is null, so re create");
                }
                cVarA = recyclerView.mAccessibilityDelegate.a();
                if (cVarA instanceof u2) {
                    u2Var = (u2) cVarA;
                    u2Var.getClass();
                    accessibilityDelegateA = y0.v0.a(view);
                    if (accessibilityDelegateA != null) {
                        if (accessibilityDelegateA instanceof y0.a) {
                            cVar = ((y0.a) accessibilityDelegateA).f25820a;
                        } else {
                            cVar = new y0.c(accessibilityDelegateA);
                        }
                    }
                    if (cVar != null) {
                        u2Var.f3478h.put(view, cVar);
                    }
                }
                y0.y0.j(view, cVarA);
                z3 = z10;
            } else {
                z3 = true;
            }
            if (recyclerView.mState.f3369g) {
                t2VarCreateViewHolder.mPreLayoutPosition = i6;
            }
            z9 = z3;
        } else {
            int iF7 = recyclerView.mAdapterHelper.f(i6, 0);
            cVar = null;
            t2VarCreateViewHolder.mBindingAdapter = null;
            t2VarCreateViewHolder.mOwnerRecyclerView = recyclerView;
            itemViewType = t2VarCreateViewHolder.getItemViewType();
            long nanoTime8 = recyclerView.getNanoTime();
            if (j10 != Long.MAX_VALUE) {
                j12 = this.f3219g.b(itemViewType).f3172d;
                if (j12 != 0) {
                    z11 = true;
                } else {
                    z11 = true;
                }
                if (!z11) {
                    z9 = true;
                    z3 = false;
                }
            }
            recyclerView.mAdapter.bindViewHolder(t2VarCreateViewHolder, iF7);
            nanoTime = recyclerView.getNanoTime() - nanoTime8;
            d2 d2VarB6 = this.f3219g.b(t2VarCreateViewHolder.getItemViewType());
            j11 = d2VarB6.f3172d;
            if (j11 != 0) {
                nanoTime = (nanoTime / 4) + ((j11 / 4) * 3);
            }
            d2VarB6.f3172d = nanoTime;
            if (recyclerView.isAccessibilityEnabled()) {
                view = t2VarCreateViewHolder.itemView;
                WeakHashMap weakHashMap5 = y0.y0.f25901a;
                if (y0.k0.c(view) == 0) {
                    z10 = true;
                    y0.k0.s(view, 1);
                } else {
                    z10 = true;
                }
                if (recyclerView.mAccessibilityDelegate == null) {
                    recyclerView.setAccessibilityDelegateCompat(new v2(recyclerView));
                    Log.d("SeslRecyclerView", "attachAccessibilityDelegate: mAccessibilityDelegate is null, so re create");
                }
                cVarA = recyclerView.mAccessibilityDelegate.a();
                if (cVarA instanceof u2) {
                    u2Var = (u2) cVarA;
                    u2Var.getClass();
                    accessibilityDelegateA = y0.v0.a(view);
                    if (accessibilityDelegateA != null) {
                        if (accessibilityDelegateA instanceof y0.a) {
                            cVar = ((y0.a) accessibilityDelegateA).f25820a;
                        } else {
                            cVar = new y0.c(accessibilityDelegateA);
                        }
                    }
                    if (cVar != null) {
                        u2Var.f3478h.put(view, cVar);
                    }
                }
                y0.y0.j(view, cVarA);
                z3 = z10;
            } else {
                z3 = true;
            }
            if (recyclerView.mState.f3369g) {
                t2VarCreateViewHolder.mPreLayoutPosition = i6;
            }
            z9 = z3;
        }
        layoutParams = t2VarCreateViewHolder.itemView.getLayoutParams();
        if (layoutParams == null) {
            y1Var = (y1) recyclerView.generateDefaultLayoutParams();
            t2VarCreateViewHolder.itemView.setLayoutParams(y1Var);
        } else if (recyclerView.checkLayoutParams(layoutParams)) {
            y1Var = (y1) recyclerView.generateLayoutParams(layoutParams);
            t2VarCreateViewHolder.itemView.setLayoutParams(y1Var);
        } else {
            y1Var = (y1) layoutParams;
        }
        y1Var.f3552e = t2VarCreateViewHolder;
        if (z2) {
            z13 = z9;
        }
        y1Var.f3555j = z13;
        return t2VarCreateViewHolder;
    }

    public final void n(t2 t2Var) {
        if (t2Var.mInChangeScrap) {
            this.f3214b.remove(t2Var);
        } else {
            this.f3213a.remove(t2Var);
        }
        t2Var.mScrapContainer = null;
        t2Var.mInChangeScrap = false;
        t2Var.clearReturnedFromScrapFlag();
    }

    public final void o() {
        x1 x1Var = this.f3220h.mLayout;
        this.f3218f = this.f3217e + (x1Var != null ? x1Var.f3512p : 0);
        ArrayList arrayList = this.f3215c;
        for (int size = arrayList.size() - 1; size >= 0 && arrayList.size() > this.f3218f; size--) {
            i(size);
        }
    }
}
