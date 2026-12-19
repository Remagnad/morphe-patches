package t3;

import android.os.Parcel;
import android.util.SparseIntArray;
import com.honeyspace.common.performance.BinderChecker;

/* JADX INFO: loaded from: classes.dex */
public final class b extends a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseIntArray f22734d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Parcel f22735e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f22736f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f22737g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f22738h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f22739i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f22740j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22741k;

    public b(Parcel parcel) {
        this(parcel, parcel.dataPosition(), parcel.dataSize(), "", new androidx.collection.b(), new androidx.collection.b(), new androidx.collection.b());
    }

    @Override // t3.a
    public final b a() {
        Parcel parcel = this.f22735e;
        int iDataPosition = parcel.dataPosition();
        int i6 = this.f22740j;
        if (i6 == this.f22736f) {
            i6 = this.f22737g;
        }
        return new b(parcel, iDataPosition, i6, com.honeyspace.ui.common.parser.a.m(new StringBuilder(), this.f22738h, BinderChecker.LINE_PREFIX), this.f22731a, this.f22732b, this.f22733c);
    }

    @Override // t3.a
    public final boolean e(int i6) {
        while (this.f22740j < this.f22737g) {
            int i10 = this.f22741k;
            if (i10 == i6) {
                return true;
            }
            if (String.valueOf(i10).compareTo(String.valueOf(i6)) > 0) {
                return false;
            }
            int i11 = this.f22740j;
            Parcel parcel = this.f22735e;
            parcel.setDataPosition(i11);
            int i12 = parcel.readInt();
            this.f22741k = parcel.readInt();
            this.f22740j += i12;
        }
        return this.f22741k == i6;
    }

    @Override // t3.a
    public final void h(int i6) {
        int i10 = this.f22739i;
        SparseIntArray sparseIntArray = this.f22734d;
        Parcel parcel = this.f22735e;
        if (i10 >= 0) {
            int i11 = sparseIntArray.get(i10);
            int iDataPosition = parcel.dataPosition();
            parcel.setDataPosition(i11);
            parcel.writeInt(iDataPosition - i11);
            parcel.setDataPosition(iDataPosition);
        }
        this.f22739i = i6;
        sparseIntArray.put(i6, parcel.dataPosition());
        parcel.writeInt(0);
        parcel.writeInt(i6);
    }

    public b(Parcel parcel, int i6, int i10, String str, androidx.collection.b bVar, androidx.collection.b bVar2, androidx.collection.b bVar3) {
        super(bVar, bVar2, bVar3);
        this.f22734d = new SparseIntArray();
        this.f22739i = -1;
        this.f22741k = -1;
        this.f22735e = parcel;
        this.f22736f = i6;
        this.f22737g = i10;
        this.f22740j = i6;
        this.f22738h = str;
    }
}
