package androidx.datastore.preferences.protobuf;

import androidx.appcompat.widget.b3;

/* JADX INFO: loaded from: classes.dex */
public class i extends h {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final byte[] f1789j;

    public i(byte[] bArr) {
        bArr.getClass();
        this.f1789j = bArr;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof h) || size() != ((h) obj).size()) {
            return false;
        }
        if (size() == 0) {
            return true;
        }
        if (!(obj instanceof i)) {
            return obj.equals(this);
        }
        i iVar = (i) obj;
        int i6 = this.f1787e;
        int i10 = iVar.f1787e;
        if (i6 != 0 && i10 != 0 && i6 != i10) {
            return false;
        }
        int size = size();
        if (size > iVar.size()) {
            throw new IllegalArgumentException("Length too large: " + size + size());
        }
        if (0 + size > iVar.size()) {
            StringBuilder sbF = b3.f("Ran off end of other: 0, ", size, ", ");
            sbF.append(iVar.size());
            throw new IllegalArgumentException(sbF.toString());
        }
        int iZ = z() + size;
        int iZ2 = z();
        int iZ3 = iVar.z() + 0;
        while (iZ2 < iZ) {
            if (this.f1789j[iZ2] != iVar.f1789j[iZ3]) {
                return false;
            }
            iZ2++;
            iZ3++;
        }
        return true;
    }

    @Override // androidx.datastore.preferences.protobuf.h
    public byte s(int i6) {
        return this.f1789j[i6];
    }

    @Override // androidx.datastore.preferences.protobuf.h
    public int size() {
        return this.f1789j.length;
    }

    @Override // androidx.datastore.preferences.protobuf.h
    public byte w(int i6) {
        return this.f1789j[i6];
    }

    public int z() {
        return 0;
    }
}
