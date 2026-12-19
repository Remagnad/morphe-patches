package com.samsung.android.gtscell.data.result;

import android.app.PendingIntent;
import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public abstract class GtsItemResult implements Parcelable {

    public static final class Error extends GtsItemResult {
        public static final CREATOR CREATOR = new CREATOR(null);
        private final String itemKey;
        private final String message;
        private PendingIntent pendingIntent;
        private final ErrorReason reason;

        public static final class CREATOR implements Parcelable.Creator<Error> {
            private CREATOR() {
            }

            public /* synthetic */ CREATOR(f fVar) {
                this();
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.Parcelable.Creator
            public Error createFromParcel(Parcel parcel) {
                k.n(parcel, "parcel");
                return new Error(parcel, (f) null);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.Parcelable.Creator
            public Error[] newArray(int i6) {
                return new Error[i6];
            }
        }

        public Error(String str, ErrorReason errorReason) {
            this(str, errorReason, null, null, 12, null);
        }

        public static /* synthetic */ Error copy$default(Error error, String str, ErrorReason errorReason, String str2, PendingIntent pendingIntent, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = error.getItemKey();
            }
            if ((i6 & 2) != 0) {
                errorReason = error.reason;
            }
            if ((i6 & 4) != 0) {
                str2 = error.message;
            }
            if ((i6 & 8) != 0) {
                pendingIntent = error.pendingIntent;
            }
            return error.copy(str, errorReason, str2, pendingIntent);
        }

        public final String component1() {
            return getItemKey();
        }

        public final ErrorReason component2() {
            return this.reason;
        }

        public final String component3() {
            return this.message;
        }

        public final PendingIntent component4() {
            return this.pendingIntent;
        }

        public final Error copy(String str, ErrorReason errorReason, String str2, PendingIntent pendingIntent) {
            k.n(str, "itemKey");
            k.n(errorReason, "reason");
            return new Error(str, errorReason, str2, pendingIntent);
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Error)) {
                return false;
            }
            Error error = (Error) obj;
            return k.d(getItemKey(), error.getItemKey()) && k.d(this.reason, error.reason) && k.d(this.message, error.message) && k.d(this.pendingIntent, error.pendingIntent);
        }

        @Override // com.samsung.android.gtscell.data.result.GtsItemResult
        public String getItemKey() {
            return this.itemKey;
        }

        public final String getMessage() {
            return this.message;
        }

        public final PendingIntent getPendingIntent() {
            return this.pendingIntent;
        }

        public final ErrorReason getReason() {
            return this.reason;
        }

        public int hashCode() {
            String itemKey = getItemKey();
            int iHashCode = (itemKey != null ? itemKey.hashCode() : 0) * 31;
            ErrorReason errorReason = this.reason;
            int iHashCode2 = (iHashCode + (errorReason != null ? errorReason.hashCode() : 0)) * 31;
            String str = this.message;
            int iHashCode3 = (iHashCode2 + (str != null ? str.hashCode() : 0)) * 31;
            PendingIntent pendingIntent = this.pendingIntent;
            return iHashCode3 + (pendingIntent != null ? pendingIntent.hashCode() : 0);
        }

        public final void setPendingIntent(PendingIntent pendingIntent) {
            this.pendingIntent = pendingIntent;
        }

        public String toString() {
            return "Error(itemKey=" + getItemKey() + ", reason=" + this.reason + ", message=" + this.message + ", pendingIntent=" + this.pendingIntent + ")";
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i6) {
            k.n(parcel, "parcel");
            parcel.writeString(getItemKey());
            parcel.writeString(this.reason.name());
            parcel.writeString(this.message);
            PendingIntent pendingIntent = this.pendingIntent;
            if (pendingIntent == null) {
                parcel.writeInt(0);
            } else {
                parcel.writeInt(1);
                pendingIntent.writeToParcel(parcel, 0);
            }
        }

        public Error(String str, ErrorReason errorReason, String str2) {
            this(str, errorReason, str2, null, 8, null);
        }

        public /* synthetic */ Error(Parcel parcel, f fVar) {
            this(parcel);
        }

        public /* synthetic */ Error(String str, ErrorReason errorReason, String str2, PendingIntent pendingIntent, int i6, f fVar) {
            this(str, errorReason, (i6 & 4) != 0 ? null : str2, (i6 & 8) != 0 ? null : pendingIntent);
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Error(String str, ErrorReason errorReason, String str2, PendingIntent pendingIntent) {
            super(null);
            k.n(str, "itemKey");
            k.n(errorReason, "reason");
            this.itemKey = str;
            this.reason = errorReason;
            this.message = str2;
            this.pendingIntent = pendingIntent;
        }

        /* JADX WARN: Illegal instructions before constructor call */
        private Error(Parcel parcel) {
            String string = parcel.readString();
            if (string != null) {
                k.i(string, "parcel.readString()!!");
                this(string, ErrorReason.Companion.toEnum(parcel.readString()), parcel.readString(), parcel.readInt() != 0 ? (PendingIntent) PendingIntent.CREATOR.createFromParcel(parcel) : null);
            } else {
                k.X();
                throw null;
            }
        }
    }

    public enum ErrorReason {
        NONE,
        UNKNOWN,
        NOT_INITIALIZE,
        UNSUPPORTED_ITEM,
        UNSUPPORTED_DEVICE,
        UNSUPPORTED_FORM_FACTOR,
        UNSUPPORTED_ONE_UI,
        PERMISSION,
        INVALID_DATA_TYPE,
        INVALID_DATA_VALUE,
        DEPENDENT_ITEM,
        EXCLUSIVE_ITEM,
        EXCEEDED_MAXIMUM_ITEM,
        TIMEOUT,
        FATAL,
        ITEM_MADE_BY_GTS;

        public static final Companion Companion = new Companion(null);

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(f fVar) {
                this();
            }

            public final ErrorReason toEnum(String str) {
                if (str != null) {
                    try {
                        ErrorReason errorReasonValueOf = ErrorReason.valueOf(str);
                        if (errorReasonValueOf != null) {
                            return errorReasonValueOf;
                        }
                    } catch (IllegalArgumentException unused) {
                        return ErrorReason.UNKNOWN;
                    }
                }
                return ErrorReason.UNKNOWN;
            }
        }
    }

    public static final class Ignore extends GtsItemResult {
        public static final Parcelable.Creator CREATOR = new Creator();
        private final String itemKey;
        private final String message;

        public static class Creator implements Parcelable.Creator {
            @Override // android.os.Parcelable.Creator
            public final Object createFromParcel(Parcel parcel) {
                k.n(parcel, "in");
                return new Ignore(parcel.readString(), parcel.readString());
            }

            @Override // android.os.Parcelable.Creator
            public final Object[] newArray(int i6) {
                return new Ignore[i6];
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Ignore(String str, String str2) {
            super(null);
            k.n(str, "itemKey");
            this.itemKey = str;
            this.message = str2;
        }

        public static /* synthetic */ Ignore copy$default(Ignore ignore, String str, String str2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = ignore.getItemKey();
            }
            if ((i6 & 2) != 0) {
                str2 = ignore.message;
            }
            return ignore.copy(str, str2);
        }

        public final String component1() {
            return getItemKey();
        }

        public final String component2() {
            return this.message;
        }

        public final Ignore copy(String str, String str2) {
            k.n(str, "itemKey");
            return new Ignore(str, str2);
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Ignore)) {
                return false;
            }
            Ignore ignore = (Ignore) obj;
            return k.d(getItemKey(), ignore.getItemKey()) && k.d(this.message, ignore.message);
        }

        @Override // com.samsung.android.gtscell.data.result.GtsItemResult
        public String getItemKey() {
            return this.itemKey;
        }

        public final String getMessage() {
            return this.message;
        }

        public int hashCode() {
            String itemKey = getItemKey();
            int iHashCode = (itemKey != null ? itemKey.hashCode() : 0) * 31;
            String str = this.message;
            return iHashCode + (str != null ? str.hashCode() : 0);
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("Ignore(itemKey=");
            sb2.append(getItemKey());
            sb2.append(", message=");
            return a.m(sb2, this.message, ")");
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i6) {
            k.n(parcel, "parcel");
            parcel.writeString(this.itemKey);
            parcel.writeString(this.message);
        }

        public /* synthetic */ Ignore(String str, String str2, int i6, f fVar) {
            this(str, (i6 & 2) != 0 ? null : str2);
        }
    }

    public static final class Info extends GtsItemResult {
        public static final Parcelable.Creator CREATOR = new Creator();
        private final String itemKey;
        private final String message;
        private PendingIntent pendingIntent;

        public static class Creator implements Parcelable.Creator {
            @Override // android.os.Parcelable.Creator
            public final Object createFromParcel(Parcel parcel) {
                k.n(parcel, "in");
                return new Info(parcel.readString(), parcel.readString(), parcel.readInt() != 0 ? (PendingIntent) PendingIntent.CREATOR.createFromParcel(parcel) : null);
            }

            @Override // android.os.Parcelable.Creator
            public final Object[] newArray(int i6) {
                return new Info[i6];
            }
        }

        public /* synthetic */ Info(String str, String str2, PendingIntent pendingIntent, int i6, f fVar) {
            this(str, str2, (i6 & 4) != 0 ? null : pendingIntent);
        }

        public static /* synthetic */ Info copy$default(Info info, String str, String str2, PendingIntent pendingIntent, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = info.getItemKey();
            }
            if ((i6 & 2) != 0) {
                str2 = info.message;
            }
            if ((i6 & 4) != 0) {
                pendingIntent = info.pendingIntent;
            }
            return info.copy(str, str2, pendingIntent);
        }

        public final String component1() {
            return getItemKey();
        }

        public final String component2() {
            return this.message;
        }

        public final PendingIntent component3() {
            return this.pendingIntent;
        }

        public final Info copy(String str, String str2, PendingIntent pendingIntent) {
            k.n(str, "itemKey");
            k.n(str2, "message");
            return new Info(str, str2, pendingIntent);
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Info)) {
                return false;
            }
            Info info = (Info) obj;
            return k.d(getItemKey(), info.getItemKey()) && k.d(this.message, info.message) && k.d(this.pendingIntent, info.pendingIntent);
        }

        @Override // com.samsung.android.gtscell.data.result.GtsItemResult
        public String getItemKey() {
            return this.itemKey;
        }

        public final String getMessage() {
            return this.message;
        }

        public final PendingIntent getPendingIntent() {
            return this.pendingIntent;
        }

        public int hashCode() {
            String itemKey = getItemKey();
            int iHashCode = (itemKey != null ? itemKey.hashCode() : 0) * 31;
            String str = this.message;
            int iHashCode2 = (iHashCode + (str != null ? str.hashCode() : 0)) * 31;
            PendingIntent pendingIntent = this.pendingIntent;
            return iHashCode2 + (pendingIntent != null ? pendingIntent.hashCode() : 0);
        }

        public final void setPendingIntent(PendingIntent pendingIntent) {
            this.pendingIntent = pendingIntent;
        }

        public String toString() {
            return "Info(itemKey=" + getItemKey() + ", message=" + this.message + ", pendingIntent=" + this.pendingIntent + ")";
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i6) {
            k.n(parcel, "parcel");
            parcel.writeString(this.itemKey);
            parcel.writeString(this.message);
            PendingIntent pendingIntent = this.pendingIntent;
            if (pendingIntent == null) {
                parcel.writeInt(0);
            } else {
                parcel.writeInt(1);
                pendingIntent.writeToParcel(parcel, 0);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Info(String str, String str2, PendingIntent pendingIntent) {
            super(null);
            k.n(str, "itemKey");
            k.n(str2, "message");
            this.itemKey = str;
            this.message = str2;
            this.pendingIntent = pendingIntent;
        }
    }

    public static final class Pass extends GtsItemResult {
        public static final Parcelable.Creator CREATOR = new Creator();
        private final String itemKey;

        public static class Creator implements Parcelable.Creator {
            @Override // android.os.Parcelable.Creator
            public final Object createFromParcel(Parcel parcel) {
                k.n(parcel, "in");
                return new Pass(parcel.readString());
            }

            @Override // android.os.Parcelable.Creator
            public final Object[] newArray(int i6) {
                return new Pass[i6];
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Pass(String str) {
            super(null);
            k.n(str, "itemKey");
            this.itemKey = str;
        }

        public static /* synthetic */ Pass copy$default(Pass pass, String str, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = pass.getItemKey();
            }
            return pass.copy(str);
        }

        public final String component1() {
            return getItemKey();
        }

        public final Pass copy(String str) {
            k.n(str, "itemKey");
            return new Pass(str);
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public boolean equals(Object obj) {
            if (this != obj) {
                return (obj instanceof Pass) && k.d(getItemKey(), ((Pass) obj).getItemKey());
            }
            return true;
        }

        @Override // com.samsung.android.gtscell.data.result.GtsItemResult
        public String getItemKey() {
            return this.itemKey;
        }

        public int hashCode() {
            String itemKey = getItemKey();
            if (itemKey != null) {
                return itemKey.hashCode();
            }
            return 0;
        }

        public String toString() {
            return "Pass(itemKey=" + getItemKey() + ")";
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i6) {
            k.n(parcel, "parcel");
            parcel.writeString(this.itemKey);
        }
    }

    public static final class Warning extends GtsItemResult {
        public static final CREATOR CREATOR = new CREATOR(null);
        private final String itemKey;
        private final String message;
        private PendingIntent pendingIntent;
        private final WarningReason reason;

        public static final class CREATOR implements Parcelable.Creator<Warning> {
            private CREATOR() {
            }

            public /* synthetic */ CREATOR(f fVar) {
                this();
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.Parcelable.Creator
            public Warning createFromParcel(Parcel parcel) {
                k.n(parcel, "parcel");
                return new Warning(parcel, (f) null);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.Parcelable.Creator
            public Warning[] newArray(int i6) {
                return new Warning[i6];
            }
        }

        public Warning(String str, WarningReason warningReason) {
            this(str, warningReason, null, null, 12, null);
        }

        public static /* synthetic */ Warning copy$default(Warning warning, String str, WarningReason warningReason, String str2, PendingIntent pendingIntent, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = warning.getItemKey();
            }
            if ((i6 & 2) != 0) {
                warningReason = warning.reason;
            }
            if ((i6 & 4) != 0) {
                str2 = warning.message;
            }
            if ((i6 & 8) != 0) {
                pendingIntent = warning.pendingIntent;
            }
            return warning.copy(str, warningReason, str2, pendingIntent);
        }

        public final String component1() {
            return getItemKey();
        }

        public final WarningReason component2() {
            return this.reason;
        }

        public final String component3() {
            return this.message;
        }

        public final PendingIntent component4() {
            return this.pendingIntent;
        }

        public final Warning copy(String str, WarningReason warningReason, String str2, PendingIntent pendingIntent) {
            k.n(str, "itemKey");
            k.n(warningReason, "reason");
            return new Warning(str, warningReason, str2, pendingIntent);
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Warning)) {
                return false;
            }
            Warning warning = (Warning) obj;
            return k.d(getItemKey(), warning.getItemKey()) && k.d(this.reason, warning.reason) && k.d(this.message, warning.message) && k.d(this.pendingIntent, warning.pendingIntent);
        }

        @Override // com.samsung.android.gtscell.data.result.GtsItemResult
        public String getItemKey() {
            return this.itemKey;
        }

        public final String getMessage() {
            return this.message;
        }

        public final PendingIntent getPendingIntent() {
            return this.pendingIntent;
        }

        public final WarningReason getReason() {
            return this.reason;
        }

        public int hashCode() {
            String itemKey = getItemKey();
            int iHashCode = (itemKey != null ? itemKey.hashCode() : 0) * 31;
            WarningReason warningReason = this.reason;
            int iHashCode2 = (iHashCode + (warningReason != null ? warningReason.hashCode() : 0)) * 31;
            String str = this.message;
            int iHashCode3 = (iHashCode2 + (str != null ? str.hashCode() : 0)) * 31;
            PendingIntent pendingIntent = this.pendingIntent;
            return iHashCode3 + (pendingIntent != null ? pendingIntent.hashCode() : 0);
        }

        public final void setPendingIntent(PendingIntent pendingIntent) {
            this.pendingIntent = pendingIntent;
        }

        public String toString() {
            return "Warning(itemKey=" + getItemKey() + ", reason=" + this.reason + ", message=" + this.message + ", pendingIntent=" + this.pendingIntent + ")";
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i6) {
            k.n(parcel, "parcel");
            parcel.writeString(getItemKey());
            parcel.writeString(this.reason.name());
            parcel.writeString(this.message);
            PendingIntent pendingIntent = this.pendingIntent;
            if (pendingIntent == null) {
                parcel.writeInt(0);
            } else {
                parcel.writeInt(1);
                pendingIntent.writeToParcel(parcel, 0);
            }
        }

        public Warning(String str, WarningReason warningReason, String str2) {
            this(str, warningReason, str2, null, 8, null);
        }

        public /* synthetic */ Warning(Parcel parcel, f fVar) {
            this(parcel);
        }

        public /* synthetic */ Warning(String str, WarningReason warningReason, String str2, PendingIntent pendingIntent, int i6, f fVar) {
            this(str, warningReason, (i6 & 4) != 0 ? null : str2, (i6 & 8) != 0 ? null : pendingIntent);
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Warning(String str, WarningReason warningReason, String str2, PendingIntent pendingIntent) {
            super(null);
            k.n(str, "itemKey");
            k.n(warningReason, "reason");
            this.itemKey = str;
            this.reason = warningReason;
            this.message = str2;
            this.pendingIntent = pendingIntent;
        }

        /* JADX WARN: Illegal instructions before constructor call */
        private Warning(Parcel parcel) {
            String string = parcel.readString();
            if (string != null) {
                k.i(string, "parcel.readString()!!");
                this(string, WarningReason.Companion.toEnum(parcel.readString()), parcel.readString(), parcel.readInt() != 0 ? (PendingIntent) PendingIntent.CREATOR.createFromParcel(parcel) : null);
            } else {
                k.X();
                throw null;
            }
        }
    }

    public enum WarningReason {
        NONE,
        UNKNOWN,
        DUPLICATED_ITEM,
        REQUIRE_USER_ACTION;

        public static final Companion Companion = new Companion(null);

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(f fVar) {
                this();
            }

            public final WarningReason toEnum(String str) {
                if (str != null) {
                    try {
                        WarningReason warningReasonValueOf = WarningReason.valueOf(str);
                        if (warningReasonValueOf != null) {
                            return warningReasonValueOf;
                        }
                    } catch (IllegalArgumentException unused) {
                        return WarningReason.UNKNOWN;
                    }
                }
                return WarningReason.UNKNOWN;
            }
        }
    }

    private GtsItemResult() {
    }

    public /* synthetic */ GtsItemResult(f fVar) {
        this();
    }

    public abstract String getItemKey();
}
