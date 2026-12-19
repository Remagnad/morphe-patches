package u3;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public final class f extends f1.b {
    public static final Parcelable.Creator<f> CREATOR = new y2(8);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f23503i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Parcelable f23504j;

    public f(Parcelable parcelable) {
        super(parcelable);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("FragmentPager.SavedState{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" position=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f23503i, "}");
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeInt(this.f23503i);
        parcel.writeParcelable(this.f23504j, i6);
    }

    public f(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        classLoader = classLoader == null ? f.class.getClassLoader() : classLoader;
        this.f23503i = parcel.readInt();
        this.f23504j = parcel.readParcelable(classLoader);
    }
}
