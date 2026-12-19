package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.Log;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class d extends ViewGroup.MarginLayoutParams {
    public int A;
    public int B;
    public final int C;
    public final int D;
    public float E;
    public float F;
    public String G;
    public float H;
    public float I;
    public int J;
    public int K;
    public int L;
    public int M;
    public int N;
    public int O;
    public int P;
    public int Q;
    public float R;
    public float S;
    public int T;
    public int U;
    public int V;
    public boolean W;
    public boolean X;
    public String Y;
    public int Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1480a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f1481a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1482b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f1483b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f1484c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public boolean f1485c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f1486d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f1487d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1488e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f1489e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f1490f;
    public int f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f1491g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public int f1492g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1493h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f1494h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1495i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f1496i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f1497j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public int f1498j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1499k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public int f1500k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1501l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public float f1502l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f1503m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public int f1504m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f1505n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public int f1506n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f1507o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public float f1508o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f1509p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public g0.e f1510p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f1511q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f1512r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f1513s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f1514t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f1515u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f1516v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f1517x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f1518y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f1519z;

    public d(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f1480a = -1;
        this.f1482b = -1;
        this.f1484c = -1.0f;
        this.f1486d = true;
        this.f1488e = -1;
        this.f1490f = -1;
        this.f1491g = -1;
        this.f1493h = -1;
        this.f1495i = -1;
        this.f1497j = -1;
        this.f1499k = -1;
        this.f1501l = -1;
        this.f1503m = -1;
        this.f1505n = -1;
        this.f1507o = -1;
        this.f1509p = -1;
        this.f1511q = 0;
        this.f1512r = 0.0f;
        this.f1513s = -1;
        this.f1514t = -1;
        this.f1515u = -1;
        this.f1516v = -1;
        this.w = Integer.MIN_VALUE;
        this.f1517x = Integer.MIN_VALUE;
        this.f1518y = Integer.MIN_VALUE;
        this.f1519z = Integer.MIN_VALUE;
        this.A = Integer.MIN_VALUE;
        this.B = Integer.MIN_VALUE;
        this.C = Integer.MIN_VALUE;
        this.D = 0;
        this.E = 0.5f;
        this.F = 0.5f;
        this.G = null;
        this.H = -1.0f;
        this.I = -1.0f;
        this.J = 0;
        this.K = 0;
        this.L = 0;
        this.M = 0;
        this.N = 0;
        this.O = 0;
        this.P = 0;
        this.Q = 0;
        this.R = 1.0f;
        this.S = 1.0f;
        this.T = -1;
        this.U = -1;
        this.V = -1;
        this.W = false;
        this.X = false;
        this.Y = null;
        this.Z = 0;
        this.f1481a0 = true;
        this.f1483b0 = true;
        this.f1485c0 = false;
        this.f1487d0 = false;
        this.f1489e0 = false;
        this.f0 = -1;
        this.f1492g0 = -1;
        this.f1494h0 = -1;
        this.f1496i0 = -1;
        this.f1498j0 = Integer.MIN_VALUE;
        this.f1500k0 = Integer.MIN_VALUE;
        this.f1502l0 = 0.5f;
        this.f1510p0 = new g0.e();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, r.f1636b);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        for (int i6 = 0; i6 < indexCount; i6++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i6);
            int i10 = c.f1479a.get(index);
            switch (i10) {
                case 1:
                    this.V = typedArrayObtainStyledAttributes.getInt(index, this.V);
                    break;
                case 2:
                    int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, this.f1509p);
                    this.f1509p = resourceId;
                    if (resourceId == -1) {
                        this.f1509p = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 3:
                    this.f1511q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f1511q);
                    break;
                case 4:
                    float f10 = typedArrayObtainStyledAttributes.getFloat(index, this.f1512r) % 360.0f;
                    this.f1512r = f10;
                    if (f10 < 0.0f) {
                        this.f1512r = (360.0f - f10) % 360.0f;
                    }
                    break;
                case 5:
                    this.f1480a = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f1480a);
                    break;
                case 6:
                    this.f1482b = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f1482b);
                    break;
                case 7:
                    this.f1484c = typedArrayObtainStyledAttributes.getFloat(index, this.f1484c);
                    break;
                case 8:
                    int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1488e);
                    this.f1488e = resourceId2;
                    if (resourceId2 == -1) {
                        this.f1488e = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 9:
                    int resourceId3 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1490f);
                    this.f1490f = resourceId3;
                    if (resourceId3 == -1) {
                        this.f1490f = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 10:
                    int resourceId4 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1491g);
                    this.f1491g = resourceId4;
                    if (resourceId4 == -1) {
                        this.f1491g = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 11:
                    int resourceId5 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1493h);
                    this.f1493h = resourceId5;
                    if (resourceId5 == -1) {
                        this.f1493h = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 12:
                    int resourceId6 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1495i);
                    this.f1495i = resourceId6;
                    if (resourceId6 == -1) {
                        this.f1495i = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 13:
                    int resourceId7 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1497j);
                    this.f1497j = resourceId7;
                    if (resourceId7 == -1) {
                        this.f1497j = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 14:
                    int resourceId8 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1499k);
                    this.f1499k = resourceId8;
                    if (resourceId8 == -1) {
                        this.f1499k = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 15:
                    int resourceId9 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1501l);
                    this.f1501l = resourceId9;
                    if (resourceId9 == -1) {
                        this.f1501l = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 16:
                    int resourceId10 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1503m);
                    this.f1503m = resourceId10;
                    if (resourceId10 == -1) {
                        this.f1503m = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 17:
                    int resourceId11 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1513s);
                    this.f1513s = resourceId11;
                    if (resourceId11 == -1) {
                        this.f1513s = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 18:
                    int resourceId12 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1514t);
                    this.f1514t = resourceId12;
                    if (resourceId12 == -1) {
                        this.f1514t = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 19:
                    int resourceId13 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1515u);
                    this.f1515u = resourceId13;
                    if (resourceId13 == -1) {
                        this.f1515u = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 20:
                    int resourceId14 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1516v);
                    this.f1516v = resourceId14;
                    if (resourceId14 == -1) {
                        this.f1516v = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    break;
                case 21:
                    this.w = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.w);
                    break;
                case 22:
                    this.f1517x = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f1517x);
                    break;
                case 23:
                    this.f1518y = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f1518y);
                    break;
                case 24:
                    this.f1519z = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.f1519z);
                    break;
                case 25:
                    this.A = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.A);
                    break;
                case 26:
                    this.B = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.B);
                    break;
                case 27:
                    this.W = typedArrayObtainStyledAttributes.getBoolean(index, this.W);
                    break;
                case 28:
                    this.X = typedArrayObtainStyledAttributes.getBoolean(index, this.X);
                    break;
                case 29:
                    this.E = typedArrayObtainStyledAttributes.getFloat(index, this.E);
                    break;
                case 30:
                    this.F = typedArrayObtainStyledAttributes.getFloat(index, this.F);
                    break;
                case 31:
                    int i11 = typedArrayObtainStyledAttributes.getInt(index, 0);
                    this.L = i11;
                    if (i11 == 1) {
                        Log.e("ConstraintLayout", "layout_constraintWidth_default=\"wrap\" is deprecated.\nUse layout_width=\"WRAP_CONTENT\" and layout_constrainedWidth=\"true\" instead.");
                    }
                    break;
                case 32:
                    int i12 = typedArrayObtainStyledAttributes.getInt(index, 0);
                    this.M = i12;
                    if (i12 == 1) {
                        Log.e("ConstraintLayout", "layout_constraintHeight_default=\"wrap\" is deprecated.\nUse layout_height=\"WRAP_CONTENT\" and layout_constrainedHeight=\"true\" instead.");
                    }
                    break;
                case 33:
                    try {
                        this.N = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.N);
                    } catch (Exception unused) {
                        if (typedArrayObtainStyledAttributes.getInt(index, this.N) == -2) {
                            this.N = -2;
                        }
                    }
                    break;
                case 34:
                    try {
                        this.P = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.P);
                    } catch (Exception unused2) {
                        if (typedArrayObtainStyledAttributes.getInt(index, this.P) == -2) {
                            this.P = -2;
                        }
                    }
                    break;
                case 35:
                    this.R = Math.max(0.0f, typedArrayObtainStyledAttributes.getFloat(index, this.R));
                    this.L = 2;
                    break;
                case 36:
                    try {
                        this.O = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.O);
                    } catch (Exception unused3) {
                        if (typedArrayObtainStyledAttributes.getInt(index, this.O) == -2) {
                            this.O = -2;
                        }
                    }
                    break;
                case 37:
                    try {
                        this.Q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.Q);
                    } catch (Exception unused4) {
                        if (typedArrayObtainStyledAttributes.getInt(index, this.Q) == -2) {
                            this.Q = -2;
                        }
                    }
                    break;
                case 38:
                    this.S = Math.max(0.0f, typedArrayObtainStyledAttributes.getFloat(index, this.S));
                    this.M = 2;
                    break;
                default:
                    switch (i10) {
                        case 44:
                            o.j(this, typedArrayObtainStyledAttributes.getString(index));
                            break;
                        case 45:
                            this.H = typedArrayObtainStyledAttributes.getFloat(index, this.H);
                            break;
                        case 46:
                            this.I = typedArrayObtainStyledAttributes.getFloat(index, this.I);
                            break;
                        case 47:
                            this.J = typedArrayObtainStyledAttributes.getInt(index, 0);
                            break;
                        case 48:
                            this.K = typedArrayObtainStyledAttributes.getInt(index, 0);
                            break;
                        case 49:
                            this.T = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.T);
                            break;
                        case 50:
                            this.U = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.U);
                            break;
                        case 51:
                            this.Y = typedArrayObtainStyledAttributes.getString(index);
                            break;
                        case 52:
                            int resourceId15 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1505n);
                            this.f1505n = resourceId15;
                            if (resourceId15 == -1) {
                                this.f1505n = typedArrayObtainStyledAttributes.getInt(index, -1);
                            }
                            break;
                        case 53:
                            int resourceId16 = typedArrayObtainStyledAttributes.getResourceId(index, this.f1507o);
                            this.f1507o = resourceId16;
                            if (resourceId16 == -1) {
                                this.f1507o = typedArrayObtainStyledAttributes.getInt(index, -1);
                            }
                            break;
                        case 54:
                            this.D = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.D);
                            break;
                        case 55:
                            this.C = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.C);
                            break;
                        default:
                            switch (i10) {
                                case 64:
                                    o.i(this, typedArrayObtainStyledAttributes, index, 0);
                                    break;
                                case 65:
                                    o.i(this, typedArrayObtainStyledAttributes, index, 1);
                                    break;
                                case 66:
                                    this.Z = typedArrayObtainStyledAttributes.getInt(index, this.Z);
                                    break;
                                case 67:
                                    this.f1486d = typedArrayObtainStyledAttributes.getBoolean(index, this.f1486d);
                                    break;
                            }
                            break;
                    }
                    break;
            }
        }
        typedArrayObtainStyledAttributes.recycle();
        a();
    }

    public final void a() {
        this.f1487d0 = false;
        this.f1481a0 = true;
        this.f1483b0 = true;
        int i6 = ((ViewGroup.MarginLayoutParams) this).width;
        if (i6 == -2 && this.W) {
            this.f1481a0 = false;
            if (this.L == 0) {
                this.L = 1;
            }
        }
        int i10 = ((ViewGroup.MarginLayoutParams) this).height;
        if (i10 == -2 && this.X) {
            this.f1483b0 = false;
            if (this.M == 0) {
                this.M = 1;
            }
        }
        if (i6 == 0 || i6 == -1) {
            this.f1481a0 = false;
            if (i6 == 0 && this.L == 1) {
                ((ViewGroup.MarginLayoutParams) this).width = -2;
                this.W = true;
            }
        }
        if (i10 == 0 || i10 == -1) {
            this.f1483b0 = false;
            if (i10 == 0 && this.M == 1) {
                ((ViewGroup.MarginLayoutParams) this).height = -2;
                this.X = true;
            }
        }
        if (this.f1484c == -1.0f && this.f1480a == -1 && this.f1482b == -1) {
            return;
        }
        this.f1487d0 = true;
        this.f1481a0 = true;
        this.f1483b0 = true;
        if (!(this.f1510p0 instanceof g0.g)) {
            this.f1510p0 = new g0.g();
        }
        ((g0.g) this.f1510p0).O(this.V);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x004a  */
    /* JADX WARN: Code duplicated, block: B:20:0x0051  */
    /* JADX WARN: Code duplicated, block: B:23:0x0058  */
    /* JADX WARN: Code duplicated, block: B:26:0x005e  */
    /* JADX WARN: Code duplicated, block: B:29:0x0064  */
    /* JADX WARN: Code duplicated, block: B:38:0x007a  */
    /* JADX WARN: Code duplicated, block: B:39:0x0082 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:40:0x0084  */
    /* JADX WARN: Code duplicated, block: B:41:0x008b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:42:0x008d  */
    @Override // android.view.ViewGroup.MarginLayoutParams, android.view.ViewGroup.LayoutParams
    public final void resolveLayoutDirection(int i6) {
        int i10;
        int i11;
        int i12;
        int i13;
        int i14 = ((ViewGroup.MarginLayoutParams) this).leftMargin;
        int i15 = ((ViewGroup.MarginLayoutParams) this).rightMargin;
        super.resolveLayoutDirection(i6);
        boolean z2 = false;
        boolean z3 = 1 == getLayoutDirection();
        this.f1494h0 = -1;
        this.f1496i0 = -1;
        this.f0 = -1;
        this.f1492g0 = -1;
        this.f1498j0 = this.w;
        this.f1500k0 = this.f1518y;
        float f10 = this.E;
        this.f1502l0 = f10;
        int i16 = this.f1480a;
        this.f1504m0 = i16;
        int i17 = this.f1482b;
        this.f1506n0 = i17;
        float f11 = this.f1484c;
        this.f1508o0 = f11;
        if (z3) {
            int i18 = this.f1513s;
            if (i18 != -1) {
                this.f1494h0 = i18;
            } else {
                int i19 = this.f1514t;
                if (i19 != -1) {
                    this.f1496i0 = i19;
                } else {
                    i10 = this.f1515u;
                    if (i10 != -1) {
                        this.f1492g0 = i10;
                        z2 = true;
                    }
                    i11 = this.f1516v;
                    if (i11 != -1) {
                        this.f0 = i11;
                        z2 = true;
                    }
                    i12 = this.A;
                    if (i12 != Integer.MIN_VALUE) {
                        this.f1500k0 = i12;
                    }
                    i13 = this.B;
                    if (i13 != Integer.MIN_VALUE) {
                        this.f1498j0 = i13;
                    }
                    if (z2) {
                        this.f1502l0 = 1.0f - f10;
                    }
                    if (this.f1487d0 && this.V == 1 && this.f1486d) {
                        if (f11 != -1.0f) {
                            this.f1508o0 = 1.0f - f11;
                            this.f1504m0 = -1;
                            this.f1506n0 = -1;
                        } else if (i16 != -1) {
                            this.f1506n0 = i16;
                            this.f1504m0 = -1;
                            this.f1508o0 = -1.0f;
                        } else if (i17 != -1) {
                            this.f1504m0 = i17;
                            this.f1506n0 = -1;
                            this.f1508o0 = -1.0f;
                        }
                    }
                }
            }
            z2 = true;
            i10 = this.f1515u;
            if (i10 != -1) {
                this.f1492g0 = i10;
                z2 = true;
            }
            i11 = this.f1516v;
            if (i11 != -1) {
                this.f0 = i11;
                z2 = true;
            }
            i12 = this.A;
            if (i12 != Integer.MIN_VALUE) {
                this.f1500k0 = i12;
            }
            i13 = this.B;
            if (i13 != Integer.MIN_VALUE) {
                this.f1498j0 = i13;
            }
            if (z2) {
                this.f1502l0 = 1.0f - f10;
            }
            if (this.f1487d0) {
                if (f11 != -1.0f) {
                    this.f1508o0 = 1.0f - f11;
                    this.f1504m0 = -1;
                    this.f1506n0 = -1;
                } else if (i16 != -1) {
                    this.f1506n0 = i16;
                    this.f1504m0 = -1;
                    this.f1508o0 = -1.0f;
                } else if (i17 != -1) {
                    this.f1504m0 = i17;
                    this.f1506n0 = -1;
                    this.f1508o0 = -1.0f;
                }
            }
        } else {
            int i20 = this.f1513s;
            if (i20 != -1) {
                this.f1492g0 = i20;
            }
            int i21 = this.f1514t;
            if (i21 != -1) {
                this.f0 = i21;
            }
            int i22 = this.f1515u;
            if (i22 != -1) {
                this.f1494h0 = i22;
            }
            int i23 = this.f1516v;
            if (i23 != -1) {
                this.f1496i0 = i23;
            }
            int i24 = this.A;
            if (i24 != Integer.MIN_VALUE) {
                this.f1498j0 = i24;
            }
            int i25 = this.B;
            if (i25 != Integer.MIN_VALUE) {
                this.f1500k0 = i25;
            }
        }
        if (this.f1515u == -1 && this.f1516v == -1 && this.f1514t == -1 && this.f1513s == -1) {
            int i26 = this.f1491g;
            if (i26 != -1) {
                this.f1494h0 = i26;
                if (((ViewGroup.MarginLayoutParams) this).rightMargin <= 0 && i15 > 0) {
                    ((ViewGroup.MarginLayoutParams) this).rightMargin = i15;
                }
            } else {
                int i27 = this.f1493h;
                if (i27 != -1) {
                    this.f1496i0 = i27;
                    if (((ViewGroup.MarginLayoutParams) this).rightMargin <= 0 && i15 > 0) {
                        ((ViewGroup.MarginLayoutParams) this).rightMargin = i15;
                    }
                }
            }
            int i28 = this.f1488e;
            if (i28 != -1) {
                this.f0 = i28;
                if (((ViewGroup.MarginLayoutParams) this).leftMargin > 0 || i14 <= 0) {
                    return;
                }
                ((ViewGroup.MarginLayoutParams) this).leftMargin = i14;
                return;
            }
            int i29 = this.f1490f;
            if (i29 != -1) {
                this.f1492g0 = i29;
                if (((ViewGroup.MarginLayoutParams) this).leftMargin > 0 || i14 <= 0) {
                    return;
                }
                ((ViewGroup.MarginLayoutParams) this).leftMargin = i14;
            }
        }
    }

    public d() {
        super(-2, -2);
        this.f1480a = -1;
        this.f1482b = -1;
        this.f1484c = -1.0f;
        this.f1486d = true;
        this.f1488e = -1;
        this.f1490f = -1;
        this.f1491g = -1;
        this.f1493h = -1;
        this.f1495i = -1;
        this.f1497j = -1;
        this.f1499k = -1;
        this.f1501l = -1;
        this.f1503m = -1;
        this.f1505n = -1;
        this.f1507o = -1;
        this.f1509p = -1;
        this.f1511q = 0;
        this.f1512r = 0.0f;
        this.f1513s = -1;
        this.f1514t = -1;
        this.f1515u = -1;
        this.f1516v = -1;
        this.w = Integer.MIN_VALUE;
        this.f1517x = Integer.MIN_VALUE;
        this.f1518y = Integer.MIN_VALUE;
        this.f1519z = Integer.MIN_VALUE;
        this.A = Integer.MIN_VALUE;
        this.B = Integer.MIN_VALUE;
        this.C = Integer.MIN_VALUE;
        this.D = 0;
        this.E = 0.5f;
        this.F = 0.5f;
        this.G = null;
        this.H = -1.0f;
        this.I = -1.0f;
        this.J = 0;
        this.K = 0;
        this.L = 0;
        this.M = 0;
        this.N = 0;
        this.O = 0;
        this.P = 0;
        this.Q = 0;
        this.R = 1.0f;
        this.S = 1.0f;
        this.T = -1;
        this.U = -1;
        this.V = -1;
        this.W = false;
        this.X = false;
        this.Y = null;
        this.Z = 0;
        this.f1481a0 = true;
        this.f1483b0 = true;
        this.f1485c0 = false;
        this.f1487d0 = false;
        this.f1489e0 = false;
        this.f0 = -1;
        this.f1492g0 = -1;
        this.f1494h0 = -1;
        this.f1496i0 = -1;
        this.f1498j0 = Integer.MIN_VALUE;
        this.f1500k0 = Integer.MIN_VALUE;
        this.f1502l0 = 0.5f;
        this.f1510p0 = new g0.e();
    }

    public d(ViewGroup.LayoutParams layoutParams) {
        super(layoutParams);
        this.f1480a = -1;
        this.f1482b = -1;
        this.f1484c = -1.0f;
        this.f1486d = true;
        this.f1488e = -1;
        this.f1490f = -1;
        this.f1491g = -1;
        this.f1493h = -1;
        this.f1495i = -1;
        this.f1497j = -1;
        this.f1499k = -1;
        this.f1501l = -1;
        this.f1503m = -1;
        this.f1505n = -1;
        this.f1507o = -1;
        this.f1509p = -1;
        this.f1511q = 0;
        this.f1512r = 0.0f;
        this.f1513s = -1;
        this.f1514t = -1;
        this.f1515u = -1;
        this.f1516v = -1;
        this.w = Integer.MIN_VALUE;
        this.f1517x = Integer.MIN_VALUE;
        this.f1518y = Integer.MIN_VALUE;
        this.f1519z = Integer.MIN_VALUE;
        this.A = Integer.MIN_VALUE;
        this.B = Integer.MIN_VALUE;
        this.C = Integer.MIN_VALUE;
        this.D = 0;
        this.E = 0.5f;
        this.F = 0.5f;
        this.G = null;
        this.H = -1.0f;
        this.I = -1.0f;
        this.J = 0;
        this.K = 0;
        this.L = 0;
        this.M = 0;
        this.N = 0;
        this.O = 0;
        this.P = 0;
        this.Q = 0;
        this.R = 1.0f;
        this.S = 1.0f;
        this.T = -1;
        this.U = -1;
        this.V = -1;
        this.W = false;
        this.X = false;
        this.Y = null;
        this.Z = 0;
        this.f1481a0 = true;
        this.f1483b0 = true;
        this.f1485c0 = false;
        this.f1487d0 = false;
        this.f1489e0 = false;
        this.f0 = -1;
        this.f1492g0 = -1;
        this.f1494h0 = -1;
        this.f1496i0 = -1;
        this.f1498j0 = Integer.MIN_VALUE;
        this.f1500k0 = Integer.MIN_VALUE;
        this.f1502l0 = 0.5f;
        this.f1510p0 = new g0.e();
    }
}
