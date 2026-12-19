.class public final Landroidx/appcompat/widget/y2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$ClassLoaderCreator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Landroidx/appcompat/widget/y2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lq/g;
    .locals 2

    const-string v0, "parcel"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p1, :cond_0

    const-class p1, Landroidx/appcompat/widget/y2;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    :cond_0
    invoke-virtual {p0, p1}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    new-instance v0, Lq/g;

    if-eqz p0, :cond_3

    const/4 v1, 0x1

    if-eq p0, v1, :cond_2

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    sget p0, Lq/l;->a:I

    sget-object p0, Lq/h;->a:Lq/h;

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unsupported MutableState policy "

    const-string v1, " was restored"

    invoke-static {v0, p0, v1}, Landroidx/appcompat/widget/b3;->d(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    sget p0, Lq/l;->a:I

    sget-object p0, Lq/m;->a:Lq/m;

    goto :goto_0

    :cond_3
    sget p0, Lq/l;->a:I

    sget-object p0, Lq/f;->a:Lq/f;

    :goto_0
    invoke-direct {v0, p1, p0}, Lq/g;-><init>(Ljava/lang/Object;Lq/k;)V

    return-object v0
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 1

    iget p0, p0, Landroidx/appcompat/widget/y2;->a:I

    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 18
    :pswitch_0
    new-instance p0, Ly6/a;

    invoke-direct {p0, p1, v0}, Ly6/a;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 19
    :pswitch_1
    new-instance p0, Lr6/b;

    invoke-direct {p0, p1, v0}, Lr6/b;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 20
    :pswitch_2
    new-instance p0, Lk6/b;

    invoke-direct {p0, p1, v0}, Lk6/b;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 21
    :pswitch_3
    new-instance p0, Lj6/c;

    invoke-direct {p0, p1, v0}, Lj6/c;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 22
    :pswitch_4
    new-instance p0, Lw3/p;

    invoke-direct {p0, p1, v0}, Lw3/p;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 23
    :pswitch_5
    new-instance p0, Lu3/f;

    invoke-direct {p0, p1, v0}, Lu3/f;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 24
    :pswitch_6
    new-instance p0, Lj3/f;

    invoke-direct {p0, p1}, Lj3/f;-><init>(Landroid/os/Parcel;)V

    return-object p0

    .line 25
    :pswitch_7
    new-instance p0, Landroidx/recyclerview/widget/i2;

    invoke-direct {p0, p1, v0}, Landroidx/recyclerview/widget/i2;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 26
    :pswitch_8
    new-instance p0, Landroidx/fragment/app/a0;

    invoke-direct {p0, p1, v0}, Landroidx/fragment/app/a0;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 27
    :pswitch_9
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p0

    if-nez p0, :cond_0

    .line 28
    sget-object p0, Lf1/b;->h:Lf1/a;

    return-object p0

    .line 29
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "superState must be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 30
    :pswitch_a
    new-instance p0, Lk0/h;

    invoke-direct {p0, p1, v0}, Lk0/h;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    :pswitch_b
    const-string p0, "parcel"

    .line 31
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-static {p1, v0}, Landroidx/appcompat/widget/y2;->a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lq/g;

    move-result-object p0

    return-object p0

    .line 33
    :pswitch_c
    new-instance p0, Landroidx/appcompat/widget/r4;

    invoke-direct {p0, p1, v0}, Landroidx/appcompat/widget/r4;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 34
    :pswitch_d
    new-instance p0, Landroidx/appcompat/widget/z2;

    invoke-direct {p0, p1, v0}, Landroidx/appcompat/widget/z2;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 35
    :goto_0
    new-instance p0, La7/w;

    invoke-direct {p0, p1, v0}, La7/w;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .locals 0

    iget p0, p0, Landroidx/appcompat/widget/y2;->a:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    new-instance p0, Ly6/a;

    invoke-direct {p0, p1, p2}, Ly6/a;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 2
    :pswitch_1
    new-instance p0, Lr6/b;

    invoke-direct {p0, p1, p2}, Lr6/b;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 3
    :pswitch_2
    new-instance p0, Lk6/b;

    invoke-direct {p0, p1, p2}, Lk6/b;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 4
    :pswitch_3
    new-instance p0, Lj6/c;

    invoke-direct {p0, p1, p2}, Lj6/c;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 5
    :pswitch_4
    new-instance p0, Lw3/p;

    invoke-direct {p0, p1, p2}, Lw3/p;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 6
    :pswitch_5
    new-instance p0, Lu3/f;

    invoke-direct {p0, p1, p2}, Lu3/f;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 7
    :pswitch_6
    new-instance p0, Lj3/f;

    invoke-direct {p0, p1}, Lj3/f;-><init>(Landroid/os/Parcel;)V

    return-object p0

    .line 8
    :pswitch_7
    new-instance p0, Landroidx/recyclerview/widget/i2;

    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/i2;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 9
    :pswitch_8
    new-instance p0, Landroidx/fragment/app/a0;

    invoke-direct {p0, p1, p2}, Landroidx/fragment/app/a0;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 10
    :pswitch_9
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p0

    if-nez p0, :cond_0

    .line 11
    sget-object p0, Lf1/b;->h:Lf1/a;

    return-object p0

    .line 12
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "superState must be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 13
    :pswitch_a
    new-instance p0, Lk0/h;

    invoke-direct {p0, p1, p2}, Lk0/h;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 14
    :pswitch_b
    invoke-static {p1, p2}, Landroidx/appcompat/widget/y2;->a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lq/g;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_c
    new-instance p0, Landroidx/appcompat/widget/r4;

    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/r4;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 16
    :pswitch_d
    new-instance p0, Landroidx/appcompat/widget/z2;

    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/z2;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    .line 17
    :goto_0
    new-instance p0, La7/w;

    invoke-direct {p0, p1, p2}, La7/w;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 0

    iget p0, p0, Landroidx/appcompat/widget/y2;->a:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-array p0, p1, [Ly6/a;

    return-object p0

    :pswitch_1
    new-array p0, p1, [Lr6/b;

    return-object p0

    :pswitch_2
    new-array p0, p1, [Lk6/b;

    return-object p0

    :pswitch_3
    new-array p0, p1, [Lj6/c;

    return-object p0

    :pswitch_4
    new-array p0, p1, [Lw3/p;

    return-object p0

    :pswitch_5
    new-array p0, p1, [Lu3/f;

    return-object p0

    :pswitch_6
    new-array p0, p1, [Lj3/f;

    return-object p0

    :pswitch_7
    new-array p0, p1, [Landroidx/recyclerview/widget/i2;

    return-object p0

    :pswitch_8
    new-array p0, p1, [Landroidx/fragment/app/a0;

    return-object p0

    :pswitch_9
    new-array p0, p1, [Lf1/b;

    return-object p0

    :pswitch_a
    new-array p0, p1, [Lk0/h;

    return-object p0

    :pswitch_b
    new-array p0, p1, [Lq/g;

    return-object p0

    :pswitch_c
    new-array p0, p1, [Landroidx/appcompat/widget/r4;

    return-object p0

    :pswitch_d
    new-array p0, p1, [Landroidx/appcompat/widget/z2;

    return-object p0

    :goto_0
    new-array p0, p1, [La7/w;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
