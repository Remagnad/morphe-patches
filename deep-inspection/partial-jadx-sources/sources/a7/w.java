package a7;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public final class w extends f1.b {
    public static final Parcelable.Creator<w> CREATOR = new y2(14);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f259i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f260j;

    public w(Parcelable parcelable) {
        super(parcelable);
    }

    public final String toString() {
        return "TextInputLayout.SavedState{" + Integer.toHexString(System.identityHashCode(this)) + " error=" + ((Object) this.f259i) + "}";
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        TextUtils.writeToParcel(this.f259i, parcel, i6);
        parcel.writeInt(this.f260j ? 1 : 0);
    }

    public w(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        this.f259i = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.f260j = parcel.readInt() == 1;
    }
}
