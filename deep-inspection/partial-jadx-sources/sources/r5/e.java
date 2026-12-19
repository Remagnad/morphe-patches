package r5;

import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.x1;
import com.google.android.flexbox.FlexboxLayoutManager;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.WeakHashMap;
import y0.j;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f21203a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean[] f21204b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int[] f21205c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long[] f21206d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long[] f21207e;

    public e(a aVar) {
        this.f21203a = aVar;
    }

    public final void a(List list, c cVar, int i6, int i10) {
        cVar.f21195i = i10;
        this.f21203a.getClass();
        cVar.f21198l = i6;
        list.add(cVar);
    }

    /* JADX WARN: Code duplicated, block: B:108:0x0224  */
    /* JADX WARN: Code duplicated, block: B:46:0x00c4  */
    public final void b(d dVar, int i6, int i10, int i11, int i12, int i13, List list) {
        int iJ;
        int iG;
        int iF;
        int iE;
        int i14;
        boolean z2;
        int iX0;
        int i15;
        int i16;
        boolean z3;
        int i17;
        int i18;
        int iO;
        int iY;
        int minimumHeight;
        int i19;
        boolean z9;
        Object obj = this.f21203a;
        FlexboxLayoutManager flexboxLayoutManager = (FlexboxLayoutManager) obj;
        boolean zE1 = flexboxLayoutManager.e1();
        int mode = View.MeasureSpec.getMode(i6);
        int size = View.MeasureSpec.getSize(i6);
        List arrayList = list == null ? new ArrayList() : list;
        dVar.f21201a = arrayList;
        boolean z10 = i13 == -1;
        if (zE1) {
            RecyclerView recyclerView = ((x1) obj).f3504h;
            if (recyclerView != null) {
                WeakHashMap weakHashMap = y0.f25901a;
                iJ = l0.f(recyclerView);
            } else {
                iJ = 0;
            }
        } else {
            iJ = ((x1) obj).J();
        }
        if (zE1) {
            RecyclerView recyclerView2 = ((x1) obj).f3504h;
            if (recyclerView2 != null) {
                WeakHashMap weakHashMap2 = y0.f25901a;
                iG = l0.e(recyclerView2);
            } else {
                iG = 0;
            }
        } else {
            iG = ((x1) obj).G();
        }
        if (zE1) {
            iF = ((x1) obj).J();
        } else {
            RecyclerView recyclerView3 = ((x1) obj).f3504h;
            if (recyclerView3 != null) {
                WeakHashMap weakHashMap3 = y0.f25901a;
                iF = l0.f(recyclerView3);
            } else {
                iF = 0;
            }
        }
        if (zE1) {
            iE = ((x1) obj).G();
        } else {
            RecyclerView recyclerView4 = ((x1) obj).f3504h;
            if (recyclerView4 != null) {
                WeakHashMap weakHashMap4 = y0.f25901a;
                iE = l0.e(recyclerView4);
            } else {
                iE = 0;
            }
        }
        c cVar = new c();
        int i20 = i12;
        cVar.f21197k = i20;
        int i21 = iJ + iG;
        cVar.f21187a = i21;
        int iA1 = flexboxLayoutManager.a1();
        int i22 = Integer.MIN_VALUE;
        int i23 = 0;
        int iCombineMeasuredStates = 0;
        while (i20 < iA1) {
            View viewZ0 = flexboxLayoutManager.Z0(i20);
            if (viewZ0 == null) {
                if (i20 == iA1 - 1) {
                    z2 = z10;
                    z9 = cVar.f21190d - cVar.f21191e != 0;
                    if (z9) {
                        a(arrayList, cVar, i20, i23);
                    }
                } else {
                    z2 = z10;
                }
                if (z9) {
                    a(arrayList, cVar, i20, i23);
                }
            } else {
                z2 = z10;
                if (viewZ0.getVisibility() == 8) {
                    int i24 = cVar.f21191e + 1;
                    cVar.f21191e = i24;
                    int i25 = cVar.f21190d + 1;
                    cVar.f21190d = i25;
                    if (i20 == iA1 + (-1) && i25 - i24 != 0) {
                        a(arrayList, cVar, i20, i23);
                    }
                } else {
                    if (viewZ0 instanceof CompoundButton) {
                        CompoundButton compoundButton = (CompoundButton) viewZ0;
                        g gVar = (g) ((b) compoundButton.getLayoutParams());
                        int i26 = gVar.f21220o;
                        int i27 = gVar.f21221p;
                        Drawable drawableA = c1.c.a(compoundButton);
                        int minimumWidth = drawableA == null ? 0 : drawableA.getMinimumWidth();
                        if (drawableA == null) {
                            i19 = -1;
                            minimumHeight = 0;
                        } else {
                            minimumHeight = drawableA.getMinimumHeight();
                            i19 = -1;
                        }
                        if (i26 == i19) {
                            i26 = minimumWidth;
                        }
                        gVar.f21220o = i26;
                        if (i27 == i19) {
                            i27 = minimumHeight;
                        }
                        gVar.f21221p = i27;
                    }
                    b bVar = (b) viewZ0.getLayoutParams();
                    g gVar2 = (g) bVar;
                    if (gVar2.f21218m == 4) {
                        cVar.f21196j.add(Integer.valueOf(i20));
                    }
                    int i28 = zE1 ? ((ViewGroup.MarginLayoutParams) gVar2).width : ((ViewGroup.MarginLayoutParams) gVar2).height;
                    float f10 = gVar2.f21219n;
                    int iRound = (f10 == -1.0f || mode != 1073741824) ? i28 : Math.round(size * f10);
                    if (zE1) {
                        iX0 = flexboxLayoutManager.X0(((ViewGroup.MarginLayoutParams) ((g) bVar)).rightMargin + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin + i21, iRound);
                        int iW0 = flexboxLayoutManager.W0(((ViewGroup.MarginLayoutParams) ((g) bVar)).bottomMargin + ((ViewGroup.MarginLayoutParams) ((g) bVar)).topMargin + iF + iE + i23, ((ViewGroup.MarginLayoutParams) ((g) bVar)).height);
                        viewZ0.measure(iX0, iW0);
                        r(viewZ0, i20, iX0, iW0);
                    } else {
                        int iX1 = flexboxLayoutManager.X0(((ViewGroup.MarginLayoutParams) ((g) bVar)).rightMargin + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin + iF + iE + i23, ((ViewGroup.MarginLayoutParams) ((g) bVar)).width);
                        int iW1 = flexboxLayoutManager.W0(((ViewGroup.MarginLayoutParams) ((g) bVar)).bottomMargin + ((ViewGroup.MarginLayoutParams) ((g) bVar)).topMargin + i21, iRound);
                        viewZ0.measure(iX1, iW1);
                        r(viewZ0, i20, iX1, iW1);
                        iX0 = iW1;
                    }
                    flexboxLayoutManager.o1(i20, viewZ0);
                    c(i20, viewZ0);
                    iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, viewZ0.getMeasuredState());
                    int i29 = cVar.f21187a;
                    int measuredWidth = (zE1 ? ((ViewGroup.MarginLayoutParams) ((g) bVar)).rightMargin : ((ViewGroup.MarginLayoutParams) ((g) bVar)).bottomMargin) + (zE1 ? ((ViewGroup.MarginLayoutParams) gVar2).leftMargin : ((ViewGroup.MarginLayoutParams) gVar2).topMargin) + (zE1 ? viewZ0.getMeasuredWidth() : viewZ0.getMeasuredHeight());
                    int size2 = arrayList.size();
                    if (flexboxLayoutManager.w != 0) {
                        if (gVar2.f21224s) {
                            i15 = mode;
                            i16 = size;
                        } else {
                            if (mode == 0) {
                                i15 = mode;
                            } else {
                                int iB = obj.b();
                                i15 = mode;
                                if (iB == -1 || iB > size2 + 1) {
                                    if (((FlexboxLayoutManager) obj).e1()) {
                                        iO = x1.F(viewZ0);
                                        iY = x1.M(viewZ0);
                                    } else {
                                        iO = x1.O(viewZ0);
                                        iY = x1.y(viewZ0);
                                    }
                                    int i30 = iY + iO;
                                    if (i30 > 0) {
                                        measuredWidth += i30;
                                    }
                                    i16 = size;
                                    if (i16 < i29 + measuredWidth) {
                                    }
                                }
                                z3 = false;
                            }
                            i16 = size;
                            z3 = false;
                        }
                        z3 = true;
                    } else {
                        i15 = mode;
                        i16 = size;
                        z3 = false;
                    }
                    if (z3) {
                        if (cVar.f21190d - cVar.f21191e > 0) {
                            a(arrayList, cVar, i20 > 0 ? i20 - 1 : 0, i23);
                            i23 += cVar.f21189c;
                        }
                        if (zE1) {
                            if (((ViewGroup.MarginLayoutParams) gVar2).height == -1) {
                                x1 x1Var = (x1) obj;
                                viewZ0.measure(iX0, flexboxLayoutManager.W0(x1Var.G() + x1Var.J() + ((ViewGroup.MarginLayoutParams) gVar2).topMargin + ((ViewGroup.MarginLayoutParams) gVar2).bottomMargin + i23, ((ViewGroup.MarginLayoutParams) gVar2).height));
                                c(i20, viewZ0);
                            }
                        } else if (((ViewGroup.MarginLayoutParams) gVar2).width == -1) {
                            x1 x1Var2 = (x1) obj;
                            viewZ0.measure(flexboxLayoutManager.X0(x1Var2.I() + x1Var2.H() + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin + ((ViewGroup.MarginLayoutParams) gVar2).rightMargin + i23, ((ViewGroup.MarginLayoutParams) gVar2).width), iX0);
                            c(i20, viewZ0);
                        }
                        cVar = new c();
                        cVar.f21190d = 1;
                        cVar.f21187a = i21;
                        cVar.f21197k = i20;
                        i17 = Integer.MIN_VALUE;
                    } else {
                        cVar.f21190d++;
                        i17 = i22;
                    }
                    boolean z11 = cVar.f21199m;
                    float f11 = gVar2.f21216k;
                    cVar.f21199m = z11 | (f11 != 0.0f);
                    boolean z12 = cVar.f21200n;
                    float f12 = gVar2.f21217l;
                    cVar.f21200n = z12 | (f12 != 0.0f);
                    int[] iArr = this.f21205c;
                    if (iArr != null) {
                        iArr[i20] = arrayList.size();
                    }
                    cVar.f21187a = (zE1 ? ((ViewGroup.MarginLayoutParams) ((g) bVar)).rightMargin : ((ViewGroup.MarginLayoutParams) ((g) bVar)).bottomMargin) + (zE1 ? ((ViewGroup.MarginLayoutParams) ((g) bVar)).leftMargin : ((ViewGroup.MarginLayoutParams) ((g) bVar)).topMargin) + (zE1 ? viewZ0.getMeasuredWidth() : viewZ0.getMeasuredHeight()) + cVar.f21187a;
                    cVar.f21192f += f11;
                    cVar.f21193g += f12;
                    flexboxLayoutManager.g(FlexboxLayoutManager.U, viewZ0);
                    if (flexboxLayoutManager.e1()) {
                        int iM = x1.M(viewZ0) + x1.F(viewZ0);
                        cVar.f21187a += iM;
                        cVar.f21188b += iM;
                    } else {
                        int iY2 = x1.y(viewZ0) + x1.O(viewZ0);
                        cVar.f21187a += iY2;
                        cVar.f21188b += iY2;
                    }
                    int iMax = Math.max(i17, flexboxLayoutManager.Y0(viewZ0) + (zE1 ? ((ViewGroup.MarginLayoutParams) ((g) bVar)).bottomMargin : ((ViewGroup.MarginLayoutParams) ((g) bVar)).rightMargin) + (zE1 ? ((ViewGroup.MarginLayoutParams) ((g) bVar)).topMargin : ((ViewGroup.MarginLayoutParams) ((g) bVar)).leftMargin) + (zE1 ? viewZ0.getMeasuredHeight() : viewZ0.getMeasuredWidth()));
                    cVar.f21189c = Math.max(cVar.f21189c, iMax);
                    if (zE1) {
                        if (flexboxLayoutManager.w != 2) {
                            cVar.f21194h = Math.max(cVar.f21194h, viewZ0.getBaseline() + ((ViewGroup.MarginLayoutParams) gVar2).topMargin);
                        } else {
                            cVar.f21194h = Math.max(cVar.f21194h, (viewZ0.getMeasuredHeight() - viewZ0.getBaseline()) + ((ViewGroup.MarginLayoutParams) gVar2).bottomMargin);
                        }
                    }
                    if (i20 == iA1 + (-1) && cVar.f21190d - cVar.f21191e != 0) {
                        a(arrayList, cVar, i20, i23);
                        i23 += cVar.f21189c;
                    }
                    i18 = i13;
                    if (i18 != -1 && arrayList.size() > 0) {
                        if (((c) arrayList.get(arrayList.size() - 1)).f21198l >= i18 && i20 >= i18 && !z2) {
                            i23 = -cVar.f21189c;
                            z10 = true;
                        }
                        if (i23 <= i11 && z10) {
                            i14 = iCombineMeasuredStates;
                            dVar.f21202b = i14;
                        }
                        i22 = iMax;
                    }
                    z10 = z2;
                    if (i23 <= i11) {
                    }
                    i22 = iMax;
                }
                i20++;
                iA1 = iA1;
                obj = obj;
                size = i16;
                iF = iF;
                mode = i15;
            }
            z10 = z2;
            i18 = i13;
            obj = obj;
            i15 = mode;
            i16 = size;
            iA1 = iA1;
            iF = iF;
            i20++;
            iA1 = iA1;
            obj = obj;
            size = i16;
            iF = iF;
            mode = i15;
        }
        i14 = iCombineMeasuredStates;
        dVar.f21202b = i14;
    }

    public final void c(int i6, View view) {
        boolean z2;
        b bVar = (b) view.getLayoutParams();
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        g gVar = (g) bVar;
        int i10 = gVar.f21220o;
        boolean z3 = true;
        if (measuredWidth >= i10 && measuredWidth <= (i10 = gVar.f21222q)) {
            z2 = false;
        } else {
            measuredWidth = i10;
            z2 = true;
        }
        int i11 = gVar.f21221p;
        if (measuredHeight < i11) {
            measuredHeight = i11;
        } else {
            int i12 = gVar.f21223r;
            if (measuredHeight > i12) {
                measuredHeight = i12;
            } else {
                z3 = z2;
            }
        }
        if (z3) {
            int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(measuredWidth, 1073741824);
            int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(measuredHeight, 1073741824);
            view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
            r(view, i6, iMakeMeasureSpec, iMakeMeasureSpec2);
            ((FlexboxLayoutManager) this.f21203a).o1(i6, view);
        }
    }

    public final void d(int i6, List list) {
        int i10 = this.f21205c[i6];
        if (i10 == -1) {
            i10 = 0;
        }
        if (list.size() > i10) {
            list.subList(i10, list.size()).clear();
        }
        int[] iArr = this.f21205c;
        int length = iArr.length - 1;
        if (i6 > length) {
            Arrays.fill(iArr, -1);
        } else {
            Arrays.fill(iArr, i6, length, -1);
        }
        long[] jArr = this.f21206d;
        int length2 = jArr.length - 1;
        if (i6 > length2) {
            Arrays.fill(jArr, 0L);
        } else {
            Arrays.fill(jArr, i6, length2, 0L);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void e(int i6, int i10, int i11) {
        int size;
        int iH;
        int I;
        a aVar = this.f21203a;
        int iA1 = ((FlexboxLayoutManager) aVar).a1();
        boolean[] zArr = this.f21204b;
        if (zArr == null) {
            this.f21204b = new boolean[Math.max(iA1, 10)];
        } else if (zArr.length < iA1) {
            this.f21204b = new boolean[Math.max(zArr.length * 2, iA1)];
        } else {
            Arrays.fill(zArr, false);
        }
        if (i11 >= ((FlexboxLayoutManager) aVar).a1()) {
            return;
        }
        int i12 = ((FlexboxLayoutManager) aVar).f4935v;
        int i13 = ((FlexboxLayoutManager) aVar).f4935v;
        if (i13 == 0 || i13 == 1) {
            int mode = View.MeasureSpec.getMode(i6);
            size = View.MeasureSpec.getSize(i6);
            int iB1 = ((FlexboxLayoutManager) aVar).b1();
            if (mode != 1073741824) {
                size = Math.min(iB1, size);
            }
            iH = ((x1) aVar).H();
            I = ((x1) aVar).I();
        } else {
            if (i13 != 2 && i13 != 3) {
                throw new IllegalArgumentException(android.support.v4.media.e.l("Invalid flex direction: ", i12));
            }
            int mode2 = View.MeasureSpec.getMode(i10);
            size = View.MeasureSpec.getSize(i10);
            if (mode2 != 1073741824) {
                size = ((FlexboxLayoutManager) aVar).b1();
            }
            iH = ((x1) aVar).J();
            I = ((x1) aVar).G();
        }
        int i14 = I + iH;
        int[] iArr = this.f21205c;
        List listC = aVar.c();
        int size2 = listC.size();
        for (int i15 = iArr != null ? iArr[i11] : 0; i15 < size2; i15++) {
            c cVar = (c) listC.get(i15);
            int i16 = cVar.f21187a;
            if (i16 < size && cVar.f21199m) {
                i(i6, i10, cVar, size, i14, false);
            } else if (i16 > size && cVar.f21200n) {
                n(i6, i10, cVar, size, i14, false);
            }
        }
    }

    public final void f(int i6) {
        int[] iArr = this.f21205c;
        if (iArr == null) {
            this.f21205c = new int[Math.max(i6, 10)];
        } else if (iArr.length < i6) {
            this.f21205c = Arrays.copyOf(this.f21205c, Math.max(iArr.length * 2, i6));
        }
    }

    public final void g(int i6) {
        long[] jArr = this.f21206d;
        if (jArr == null) {
            this.f21206d = new long[Math.max(i6, 10)];
        } else if (jArr.length < i6) {
            this.f21206d = Arrays.copyOf(this.f21206d, Math.max(jArr.length * 2, i6));
        }
    }

    public final void h(int i6) {
        long[] jArr = this.f21207e;
        if (jArr == null) {
            this.f21207e = new long[Math.max(i6, 10)];
        } else if (jArr.length < i6) {
            this.f21207e = Arrays.copyOf(this.f21207e, Math.max(jArr.length * 2, i6));
        }
    }

    /* JADX WARN: Code duplicated, block: B:47:0x00dc  */
    public final void i(int i6, int i10, c cVar, int i11, int i12, boolean z2) {
        int i13;
        int i14;
        boolean z3;
        int iMax;
        double d3;
        double d5;
        float f10 = cVar.f21192f;
        boolean z9 = false;
        if (f10 <= 0.0f || i11 < (i13 = cVar.f21187a)) {
            return;
        }
        float f11 = (i11 - i13) / f10;
        cVar.f21187a = i12 + cVar.f21188b;
        if (!z2) {
            cVar.f21189c = Integer.MIN_VALUE;
        }
        int i15 = 0;
        boolean z10 = false;
        int i16 = 0;
        float f12 = 0.0f;
        while (i15 < cVar.f21190d) {
            int i17 = cVar.f21197k + i15;
            FlexboxLayoutManager flexboxLayoutManager = (FlexboxLayoutManager) this.f21203a;
            View viewZ0 = flexboxLayoutManager.Z0(i17);
            if (viewZ0 == null || viewZ0.getVisibility() == 8) {
                i14 = i15;
                z3 = z9;
                i13 = i13;
            } else {
                b bVar = (b) viewZ0.getLayoutParams();
                int i18 = flexboxLayoutManager.f4935v;
                if (i18 == 0 || i18 == 1) {
                    i14 = i15;
                    int measuredWidth = viewZ0.getMeasuredWidth();
                    long[] jArr = this.f21207e;
                    if (jArr != null) {
                        measuredWidth = (int) jArr[i17];
                    }
                    int measuredHeight = viewZ0.getMeasuredHeight();
                    long[] jArr2 = this.f21207e;
                    if (jArr2 != null) {
                        measuredHeight = (int) (jArr2[i17] >> 32);
                    }
                    if (this.f21204b[i17]) {
                        z3 = false;
                    } else {
                        g gVar = (g) bVar;
                        float f13 = gVar.f21216k;
                        z3 = false;
                        if (f13 > 0.0f) {
                            float f14 = (f11 * f13) + measuredWidth;
                            if (i14 == cVar.f21190d - 1) {
                                f14 += f12;
                                f12 = 0.0f;
                            }
                            int iRound = Math.round(f14);
                            int i19 = gVar.f21222q;
                            if (iRound > i19) {
                                this.f21204b[i17] = true;
                                cVar.f21192f -= f13;
                                z10 = true;
                            } else {
                                float f15 = (f14 - iRound) + f12;
                                double d10 = f15;
                                if (d10 > 1.0d) {
                                    iRound++;
                                    d3 = d10 - 1.0d;
                                } else {
                                    if (d10 < -1.0d) {
                                        iRound--;
                                        d3 = d10 + 1.0d;
                                    }
                                    i19 = iRound;
                                    f12 = f15;
                                }
                                f15 = (float) d3;
                                i19 = iRound;
                                f12 = f15;
                            }
                            int iJ = j(i10, bVar, cVar.f21195i);
                            int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i19, 1073741824);
                            viewZ0.measure(iMakeMeasureSpec, iJ);
                            int measuredWidth2 = viewZ0.getMeasuredWidth();
                            int measuredHeight2 = viewZ0.getMeasuredHeight();
                            r(viewZ0, i17, iMakeMeasureSpec, iJ);
                            flexboxLayoutManager.o1(i17, viewZ0);
                            measuredWidth = measuredWidth2;
                            measuredHeight = measuredHeight2;
                        }
                    }
                    g gVar2 = (g) bVar;
                    int iMax2 = Math.max(i16, flexboxLayoutManager.Y0(viewZ0) + measuredHeight + ((ViewGroup.MarginLayoutParams) gVar2).topMargin + ((ViewGroup.MarginLayoutParams) gVar2).bottomMargin);
                    cVar.f21187a = measuredWidth + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin + ((ViewGroup.MarginLayoutParams) gVar2).rightMargin + cVar.f21187a;
                    iMax = iMax2;
                } else {
                    int measuredHeight3 = viewZ0.getMeasuredHeight();
                    long[] jArr3 = this.f21207e;
                    if (jArr3 != null) {
                        measuredHeight3 = (int) (jArr3[i17] >> 32);
                    }
                    int measuredWidth3 = viewZ0.getMeasuredWidth();
                    long[] jArr4 = this.f21207e;
                    if (jArr4 != null) {
                        measuredWidth3 = (int) jArr4[i17];
                    }
                    if (this.f21204b[i17]) {
                        i14 = i15;
                    } else {
                        g gVar3 = (g) bVar;
                        float f16 = gVar3.f21216k;
                        if (f16 > 0.0f) {
                            float f17 = (f11 * f16) + measuredHeight3;
                            if (i15 == cVar.f21190d - 1) {
                                f17 += f12;
                                f12 = 0.0f;
                            }
                            int iRound2 = Math.round(f17);
                            int i20 = gVar3.f21223r;
                            if (iRound2 > i20) {
                                this.f21204b[i17] = true;
                                cVar.f21192f -= f16;
                                i14 = i15;
                                iRound2 = i20;
                                z10 = true;
                            } else {
                                float f18 = (f17 - iRound2) + f12;
                                i14 = i15;
                                double d11 = f18;
                                if (d11 > 1.0d) {
                                    iRound2++;
                                    d5 = d11 - 1.0d;
                                } else if (d11 < -1.0d) {
                                    iRound2--;
                                    d5 = d11 + 1.0d;
                                } else {
                                    f12 = f18;
                                }
                                f12 = (float) d5;
                            }
                            int iK = k(i6, bVar, cVar.f21195i);
                            int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(iRound2, 1073741824);
                            viewZ0.measure(iK, iMakeMeasureSpec2);
                            measuredWidth3 = viewZ0.getMeasuredWidth();
                            measuredHeight3 = viewZ0.getMeasuredHeight();
                            r(viewZ0, i17, iK, iMakeMeasureSpec2);
                            flexboxLayoutManager.o1(i17, viewZ0);
                        } else {
                            i14 = i15;
                        }
                    }
                    g gVar4 = (g) bVar;
                    iMax = Math.max(i16, flexboxLayoutManager.Y0(viewZ0) + measuredWidth3 + ((ViewGroup.MarginLayoutParams) gVar4).leftMargin + ((ViewGroup.MarginLayoutParams) gVar4).rightMargin);
                    cVar.f21187a = measuredHeight3 + ((ViewGroup.MarginLayoutParams) gVar4).topMargin + ((ViewGroup.MarginLayoutParams) gVar4).bottomMargin + cVar.f21187a;
                    z3 = false;
                }
                cVar.f21189c = Math.max(cVar.f21189c, iMax);
                i16 = iMax;
            }
            i15 = i14 + 1;
            z9 = z3;
            i13 = i13;
        }
        int i21 = i13;
        if (!z10 || i21 == cVar.f21187a) {
            return;
        }
        i(i6, i10, cVar, i11, i12, true);
    }

    public final int j(int i6, b bVar, int i10) {
        Object obj = this.f21203a;
        x1 x1Var = (x1) obj;
        g gVar = (g) bVar;
        int iW0 = ((FlexboxLayoutManager) obj).W0(x1Var.G() + x1Var.J() + ((ViewGroup.MarginLayoutParams) gVar).topMargin + ((ViewGroup.MarginLayoutParams) gVar).bottomMargin + i10, ((ViewGroup.MarginLayoutParams) gVar).height);
        int size = View.MeasureSpec.getSize(iW0);
        int i11 = gVar.f21223r;
        if (size > i11) {
            return View.MeasureSpec.makeMeasureSpec(i11, View.MeasureSpec.getMode(iW0));
        }
        int i12 = gVar.f21221p;
        return size < i12 ? View.MeasureSpec.makeMeasureSpec(i12, View.MeasureSpec.getMode(iW0)) : iW0;
    }

    public final int k(int i6, b bVar, int i10) {
        Object obj = this.f21203a;
        x1 x1Var = (x1) obj;
        g gVar = (g) bVar;
        int iX0 = ((FlexboxLayoutManager) obj).X0(x1Var.I() + x1Var.H() + ((ViewGroup.MarginLayoutParams) gVar).leftMargin + ((ViewGroup.MarginLayoutParams) gVar).rightMargin + i10, ((ViewGroup.MarginLayoutParams) gVar).width);
        int size = View.MeasureSpec.getSize(iX0);
        int i11 = gVar.f21222q;
        if (size > i11) {
            return View.MeasureSpec.makeMeasureSpec(i11, View.MeasureSpec.getMode(iX0));
        }
        int i12 = gVar.f21220o;
        return size < i12 ? View.MeasureSpec.makeMeasureSpec(i12, View.MeasureSpec.getMode(iX0)) : iX0;
    }

    public final void l(View view, c cVar, int i6, int i10, int i11, int i12) {
        b bVar = (b) view.getLayoutParams();
        FlexboxLayoutManager flexboxLayoutManager = (FlexboxLayoutManager) this.f21203a;
        int i13 = flexboxLayoutManager.f4937y;
        g gVar = (g) bVar;
        int i14 = gVar.f21218m;
        if (i14 != -1) {
            i13 = i14;
        }
        int i15 = cVar.f21189c;
        if (i13 != 0) {
            if (i13 == 1) {
                if (flexboxLayoutManager.w != 2) {
                    int i16 = i10 + i15;
                    int measuredHeight = i16 - view.getMeasuredHeight();
                    int i17 = ((ViewGroup.MarginLayoutParams) gVar).bottomMargin;
                    view.layout(i6, measuredHeight - i17, i11, i16 - i17);
                    return;
                }
                view.layout(i6, view.getMeasuredHeight() + (i10 - i15) + ((ViewGroup.MarginLayoutParams) gVar).topMargin, i11, view.getMeasuredHeight() + (i12 - i15) + ((ViewGroup.MarginLayoutParams) gVar).topMargin);
                return;
            }
            if (i13 == 2) {
                int measuredHeight2 = (((i15 - view.getMeasuredHeight()) + ((ViewGroup.MarginLayoutParams) gVar).topMargin) - ((ViewGroup.MarginLayoutParams) gVar).bottomMargin) / 2;
                if (flexboxLayoutManager.w != 2) {
                    int i18 = i10 + measuredHeight2;
                    view.layout(i6, i18, i11, view.getMeasuredHeight() + i18);
                    return;
                } else {
                    int i19 = i10 - measuredHeight2;
                    view.layout(i6, i19, i11, view.getMeasuredHeight() + i19);
                    return;
                }
            }
            if (i13 == 3) {
                if (flexboxLayoutManager.w != 2) {
                    int iMax = Math.max(cVar.f21194h - view.getBaseline(), ((ViewGroup.MarginLayoutParams) gVar).topMargin);
                    view.layout(i6, i10 + iMax, i11, i12 + iMax);
                    return;
                } else {
                    int iMax2 = Math.max(view.getBaseline() + (cVar.f21194h - view.getMeasuredHeight()), ((ViewGroup.MarginLayoutParams) gVar).bottomMargin);
                    view.layout(i6, i10 - iMax2, i11, i12 - iMax2);
                    return;
                }
            }
            if (i13 != 4) {
                return;
            }
        }
        if (flexboxLayoutManager.w != 2) {
            int i20 = ((ViewGroup.MarginLayoutParams) gVar).topMargin;
            view.layout(i6, i10 + i20, i11, i12 + i20);
        } else {
            int i21 = ((ViewGroup.MarginLayoutParams) gVar).bottomMargin;
            view.layout(i6, i10 - i21, i11, i12 - i21);
        }
    }

    public final void m(View view, c cVar, boolean z2, int i6, int i10, int i11, int i12) {
        b bVar = (b) view.getLayoutParams();
        int i13 = ((FlexboxLayoutManager) this.f21203a).f4937y;
        g gVar = (g) bVar;
        int i14 = gVar.f21218m;
        if (i14 != -1) {
            i13 = i14;
        }
        int i15 = cVar.f21189c;
        if (i13 != 0) {
            if (i13 == 1) {
                if (!z2) {
                    view.layout(((i6 + i15) - view.getMeasuredWidth()) - ((ViewGroup.MarginLayoutParams) gVar).rightMargin, i10, ((i11 + i15) - view.getMeasuredWidth()) - ((ViewGroup.MarginLayoutParams) gVar).rightMargin, i12);
                    return;
                }
                view.layout(view.getMeasuredWidth() + (i6 - i15) + ((ViewGroup.MarginLayoutParams) gVar).leftMargin, i10, view.getMeasuredWidth() + (i11 - i15) + ((ViewGroup.MarginLayoutParams) gVar).leftMargin, i12);
                return;
            }
            if (i13 == 2) {
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
                int iC = ((j.c(marginLayoutParams) + (i15 - view.getMeasuredWidth())) - j.b(marginLayoutParams)) / 2;
                if (z2) {
                    view.layout(i6 - iC, i10, i11 - iC, i12);
                    return;
                } else {
                    view.layout(i6 + iC, i10, i11 + iC, i12);
                    return;
                }
            }
            if (i13 != 3 && i13 != 4) {
                return;
            }
        }
        if (z2) {
            int i16 = ((ViewGroup.MarginLayoutParams) gVar).rightMargin;
            view.layout(i6 - i16, i10, i11 - i16, i12);
        } else {
            int i17 = ((ViewGroup.MarginLayoutParams) gVar).leftMargin;
            view.layout(i6 + i17, i10, i11 + i17, i12);
        }
    }

    public final void n(int i6, int i10, c cVar, int i11, int i12, boolean z2) {
        boolean z3;
        int iMax;
        int i13 = cVar.f21187a;
        float f10 = cVar.f21193g;
        boolean z9 = false;
        if (f10 <= 0.0f || i11 > i13) {
            return;
        }
        float f11 = (i13 - i11) / f10;
        cVar.f21187a = i12 + cVar.f21188b;
        if (!z2) {
            cVar.f21189c = Integer.MIN_VALUE;
        }
        int i14 = 0;
        boolean z10 = false;
        int i15 = 0;
        float f12 = 0.0f;
        while (i14 < cVar.f21190d) {
            int i16 = cVar.f21197k + i14;
            FlexboxLayoutManager flexboxLayoutManager = (FlexboxLayoutManager) this.f21203a;
            View viewZ0 = flexboxLayoutManager.Z0(i16);
            if (viewZ0 == null || viewZ0.getVisibility() == 8) {
                z3 = z9;
            } else {
                b bVar = (b) viewZ0.getLayoutParams();
                int i17 = flexboxLayoutManager.f4935v;
                if (i17 == 0 || i17 == 1) {
                    int measuredWidth = viewZ0.getMeasuredWidth();
                    long[] jArr = this.f21207e;
                    if (jArr != null) {
                        measuredWidth = (int) jArr[i16];
                    }
                    int measuredHeight = viewZ0.getMeasuredHeight();
                    long[] jArr2 = this.f21207e;
                    if (jArr2 != null) {
                        measuredHeight = (int) (jArr2[i16] >> 32);
                    }
                    if (this.f21204b[i16]) {
                        z3 = false;
                    } else {
                        g gVar = (g) bVar;
                        float f13 = gVar.f21217l;
                        z3 = false;
                        if (f13 > 0.0f) {
                            float f14 = measuredWidth - (f11 * f13);
                            if (i14 == cVar.f21190d - 1) {
                                f14 += f12;
                                f12 = 0.0f;
                            }
                            int iRound = Math.round(f14);
                            int i18 = gVar.f21220o;
                            if (iRound < i18) {
                                this.f21204b[i16] = true;
                                cVar.f21193g -= f13;
                                z10 = true;
                            } else {
                                float f15 = (f14 - iRound) + f12;
                                double d3 = f15;
                                if (d3 > 1.0d) {
                                    iRound++;
                                    f15 -= 1.0f;
                                } else if (d3 < -1.0d) {
                                    iRound--;
                                    f15 += 1.0f;
                                }
                                f12 = f15;
                                i18 = iRound;
                            }
                            int iJ = j(i10, bVar, cVar.f21195i);
                            int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i18, 1073741824);
                            viewZ0.measure(iMakeMeasureSpec, iJ);
                            int measuredWidth2 = viewZ0.getMeasuredWidth();
                            int measuredHeight2 = viewZ0.getMeasuredHeight();
                            r(viewZ0, i16, iMakeMeasureSpec, iJ);
                            flexboxLayoutManager.o1(i16, viewZ0);
                            measuredWidth = measuredWidth2;
                            measuredHeight = measuredHeight2;
                        }
                    }
                    g gVar2 = (g) bVar;
                    int iMax2 = Math.max(i15, flexboxLayoutManager.Y0(viewZ0) + measuredHeight + ((ViewGroup.MarginLayoutParams) gVar2).topMargin + ((ViewGroup.MarginLayoutParams) gVar2).bottomMargin);
                    cVar.f21187a = measuredWidth + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin + ((ViewGroup.MarginLayoutParams) gVar2).rightMargin + cVar.f21187a;
                    iMax = iMax2;
                } else {
                    int measuredHeight3 = viewZ0.getMeasuredHeight();
                    long[] jArr3 = this.f21207e;
                    if (jArr3 != null) {
                        measuredHeight3 = (int) (jArr3[i16] >> 32);
                    }
                    int measuredWidth3 = viewZ0.getMeasuredWidth();
                    long[] jArr4 = this.f21207e;
                    if (jArr4 != null) {
                        measuredWidth3 = (int) jArr4[i16];
                    }
                    if (!this.f21204b[i16]) {
                        g gVar3 = (g) bVar;
                        float f16 = gVar3.f21217l;
                        if (f16 > 0.0f) {
                            float f17 = measuredHeight3 - (f11 * f16);
                            if (i14 == cVar.f21190d - 1) {
                                f17 += f12;
                                f12 = 0.0f;
                            }
                            int iRound2 = Math.round(f17);
                            int i19 = gVar3.f21221p;
                            if (iRound2 < i19) {
                                this.f21204b[i16] = true;
                                cVar.f21193g -= f16;
                                z10 = true;
                            } else {
                                float f18 = (f17 - iRound2) + f12;
                                double d5 = f18;
                                if (d5 > 1.0d) {
                                    iRound2++;
                                    f18 -= 1.0f;
                                } else if (d5 < -1.0d) {
                                    iRound2--;
                                    f18 += 1.0f;
                                }
                                f12 = f18;
                                i19 = iRound2;
                            }
                            int iK = k(i6, bVar, cVar.f21195i);
                            int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i19, 1073741824);
                            viewZ0.measure(iK, iMakeMeasureSpec2);
                            measuredWidth3 = viewZ0.getMeasuredWidth();
                            int measuredHeight4 = viewZ0.getMeasuredHeight();
                            r(viewZ0, i16, iK, iMakeMeasureSpec2);
                            flexboxLayoutManager.o1(i16, viewZ0);
                            measuredHeight3 = measuredHeight4;
                        }
                    }
                    g gVar4 = (g) bVar;
                    iMax = Math.max(i15, flexboxLayoutManager.Y0(viewZ0) + measuredWidth3 + ((ViewGroup.MarginLayoutParams) gVar4).leftMargin + ((ViewGroup.MarginLayoutParams) gVar4).rightMargin);
                    cVar.f21187a = measuredHeight3 + ((ViewGroup.MarginLayoutParams) gVar4).topMargin + ((ViewGroup.MarginLayoutParams) gVar4).bottomMargin + cVar.f21187a;
                    z3 = false;
                }
                cVar.f21189c = Math.max(cVar.f21189c, iMax);
                i15 = iMax;
            }
            i14++;
            z9 = z3;
        }
        if (!z10 || i13 == cVar.f21187a) {
            return;
        }
        n(i6, i10, cVar, i11, i12, true);
    }

    public final void o(int i6, View view, int i10) {
        b bVar = (b) view.getLayoutParams();
        int i11 = i6 - ((ViewGroup.MarginLayoutParams) ((g) bVar)).leftMargin;
        g gVar = (g) bVar;
        int i12 = i11 - ((ViewGroup.MarginLayoutParams) gVar).rightMargin;
        a aVar = this.f21203a;
        int iMin = Math.min(Math.max(i12 - ((FlexboxLayoutManager) aVar).Y0(view), gVar.f21220o), gVar.f21222q);
        long[] jArr = this.f21207e;
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(jArr != null ? (int) (jArr[i10] >> 32) : view.getMeasuredHeight(), 1073741824);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(iMin, 1073741824);
        view.measure(iMakeMeasureSpec2, iMakeMeasureSpec);
        r(view, i10, iMakeMeasureSpec2, iMakeMeasureSpec);
        ((FlexboxLayoutManager) aVar).o1(i10, view);
    }

    public final void p(int i6, View view, int i10) {
        b bVar = (b) view.getLayoutParams();
        int i11 = i6 - ((ViewGroup.MarginLayoutParams) ((g) bVar)).topMargin;
        g gVar = (g) bVar;
        int i12 = i11 - ((ViewGroup.MarginLayoutParams) gVar).bottomMargin;
        a aVar = this.f21203a;
        int iMin = Math.min(Math.max(i12 - ((FlexboxLayoutManager) aVar).Y0(view), gVar.f21221p), gVar.f21223r);
        long[] jArr = this.f21207e;
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(jArr != null ? (int) jArr[i10] : view.getMeasuredWidth(), 1073741824);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(iMin, 1073741824);
        view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
        r(view, i10, iMakeMeasureSpec, iMakeMeasureSpec2);
        ((FlexboxLayoutManager) aVar).o1(i10, view);
    }

    public final void q(int i6) {
        View viewZ0;
        int i10;
        a aVar = this.f21203a;
        FlexboxLayoutManager flexboxLayoutManager = (FlexboxLayoutManager) aVar;
        if (i6 >= flexboxLayoutManager.a1()) {
            return;
        }
        int i11 = flexboxLayoutManager.f4935v;
        if (flexboxLayoutManager.f4937y != 4) {
            for (c cVar : aVar.c()) {
                for (Integer num : cVar.f21196j) {
                    View viewZ1 = ((FlexboxLayoutManager) aVar).Z0(num.intValue());
                    if (i11 == 0 || i11 == 1) {
                        p(cVar.f21189c, viewZ1, num.intValue());
                    } else {
                        if (i11 != 2 && i11 != 3) {
                            throw new IllegalArgumentException(android.support.v4.media.e.l("Invalid flex direction: ", i11));
                        }
                        o(cVar.f21189c, viewZ1, num.intValue());
                    }
                }
            }
            return;
        }
        int[] iArr = this.f21205c;
        List listC = aVar.c();
        int size = listC.size();
        for (int i12 = iArr != null ? iArr[i6] : 0; i12 < size; i12++) {
            c cVar2 = (c) listC.get(i12);
            int i13 = cVar2.f21190d;
            for (int i14 = 0; i14 < i13; i14++) {
                int i15 = cVar2.f21197k + i14;
                FlexboxLayoutManager flexboxLayoutManager2 = (FlexboxLayoutManager) aVar;
                if (i14 < flexboxLayoutManager2.a1() && (viewZ0 = flexboxLayoutManager2.Z0(i15)) != null && viewZ0.getVisibility() != 8 && ((i10 = ((g) ((b) viewZ0.getLayoutParams())).f21218m) == -1 || i10 == 4)) {
                    if (i11 == 0 || i11 == 1) {
                        p(cVar2.f21189c, viewZ0, i15);
                    } else {
                        if (i11 != 2 && i11 != 3) {
                            throw new IllegalArgumentException(android.support.v4.media.e.l("Invalid flex direction: ", i11));
                        }
                        o(cVar2.f21189c, viewZ0, i15);
                    }
                }
            }
        }
    }

    public final void r(View view, int i6, int i10, int i11) {
        long[] jArr = this.f21206d;
        if (jArr != null) {
            jArr[i6] = (((long) i10) & 4294967295L) | (((long) i11) << 32);
        }
        long[] jArr2 = this.f21207e;
        if (jArr2 != null) {
            jArr2[i6] = (((long) view.getMeasuredWidth()) & 4294967295L) | (((long) view.getMeasuredHeight()) << 32);
        }
    }
}
