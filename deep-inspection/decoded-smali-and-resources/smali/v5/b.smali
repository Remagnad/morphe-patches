.class public abstract Lv5/b;
.super La6/a;
.source "SourceFile"

# interfaces
.implements Lv5/a;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "com.google.android.gms.common.internal.ICertData"

    invoke-direct {p0, v0}, La6/a;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final Y(ILandroid/os/Parcel;)Z
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    check-cast p0, Lt5/g;

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    iget p0, p0, Lt5/g;->e:I

    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    :cond_1
    check-cast p0, Lt5/g;

    invoke-virtual {p0}, Lt5/g;->Z()[B

    move-result-object p0

    new-instance p1, Ly5/a;

    invoke-direct {p1, p0}, Ly5/a;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    sget p0, La6/b;->a:I

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    :goto_0
    return v0
.end method
