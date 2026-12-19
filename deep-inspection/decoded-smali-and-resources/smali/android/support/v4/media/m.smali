.class public final Landroid/support/v4/media/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Landroid/support/v4/media/m;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 2

    iget p0, p0, Landroid/support/v4/media/m;->a:I

    packed-switch p0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    new-instance p0, Landroidx/recyclerview/widget/c3;

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/c3;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_1
    new-instance p0, Landroidx/recyclerview/widget/s0;

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/s0;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_2
    new-instance p0, Ls2/g0;

    invoke-direct {p0, p1}, Ls2/g0;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_3
    new-instance p0, Ls2/f0;

    invoke-direct {p0, p1}, Ls2/f0;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_4
    new-instance p0, Ls2/q;

    invoke-direct {p0, p1}, Ls2/q;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_5
    new-instance p0, Ls2/h;

    invoke-direct {p0, p1}, Ls2/h;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_6
    new-instance p0, Ls2/f;

    invoke-direct {p0, p1}, Ls2/f;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_7
    new-instance p0, Ls2/d;

    invoke-direct {p0, p1}, Ls2/d;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_8
    new-instance p0, Ls2/c;

    invoke-direct {p0, p1}, Ls2/c;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_9
    new-instance p0, Landroidx/picker/widget/y1;

    invoke-direct {p0, p1}, Landroidx/picker/widget/y1;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_a
    new-instance p0, Landroidx/picker/widget/m0;

    invoke-direct {p0, p1}, Landroidx/picker/widget/m0;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_b
    const-string p0, "parcel"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ln2/c;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-direct {p0, v0, p1, v1}, Ln2/c;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    return-object p0

    :pswitch_c
    new-instance p0, Landroidx/fragment/app/d1;

    invoke-direct {p0, p1}, Landroidx/fragment/app/d1;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_d
    new-instance p0, Landroidx/fragment/app/z0;

    invoke-direct {p0, p1}, Landroidx/fragment/app/z0;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_e
    new-instance p0, Landroidx/fragment/app/u0;

    invoke-direct {p0, p1}, Landroidx/fragment/app/u0;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_f
    new-instance p0, Landroidx/fragment/app/c;

    invoke-direct {p0, p1}, Landroidx/fragment/app/c;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_10
    new-instance p0, Landroidx/fragment/app/b;

    invoke-direct {p0, p1}, Landroidx/fragment/app/b;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_11
    new-instance p0, Lc1/m;

    invoke-direct {p0, p1}, Lc1/m;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_12
    new-instance p0, Landroidx/appcompat/widget/y3;

    invoke-direct {p0, p1}, Landroidx/appcompat/widget/y3;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_13
    new-instance p0, Landroidx/appcompat/widget/t3;

    invoke-direct {p0, p1}, Landroidx/appcompat/widget/t3;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_14
    new-instance p0, Landroidx/appcompat/widget/k3;

    invoke-direct {p0, p1}, Landroidx/appcompat/widget/k3;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_15
    new-instance p0, Landroidx/appcompat/widget/m0;

    invoke-direct {p0, p1}, Landroidx/appcompat/widget/m0;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_16
    new-instance p0, Landroidx/activity/result/k;

    invoke-direct {p0, p1}, Landroidx/activity/result/k;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_17
    new-instance p0, Landroidx/activity/result/a;

    invoke-direct {p0, p1}, Landroidx/activity/result/a;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_18
    new-instance p0, La/c;

    invoke-direct {p0, p1}, La/c;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_19
    new-instance p0, Landroid/support/v4/media/RatingCompat;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    invoke-direct {p0, v0, p1}, Landroid/support/v4/media/RatingCompat;-><init>(IF)V

    return-object p0

    :pswitch_1a
    new-instance p0, Landroid/support/v4/media/MediaMetadataCompat;

    invoke-direct {p0, p1}, Landroid/support/v4/media/MediaMetadataCompat;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :pswitch_1b
    sget-object p0, Landroid/media/MediaDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/MediaDescriptionCompat;->a(Ljava/lang/Object;)Landroid/support/v4/media/MediaDescriptionCompat;

    move-result-object p0

    return-object p0

    :pswitch_1c
    new-instance p0, Landroid/support/v4/media/MediaBrowserCompat$MediaItem;

    invoke-direct {p0, p1}, Landroid/support/v4/media/MediaBrowserCompat$MediaItem;-><init>(Landroid/os/Parcel;)V

    return-object p0

    :goto_0
    new-instance p0, Landroidx/recyclerview/widget/d3;

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/d3;-><init>(Landroid/os/Parcel;)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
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

    iget p0, p0, Landroid/support/v4/media/m;->a:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-array p0, p1, [Landroidx/recyclerview/widget/c3;

    return-object p0

    :pswitch_1
    new-array p0, p1, [Landroidx/recyclerview/widget/s0;

    return-object p0

    :pswitch_2
    new-array p0, p1, [Ls2/g0;

    return-object p0

    :pswitch_3
    new-array p0, p1, [Ls2/f0;

    return-object p0

    :pswitch_4
    new-array p0, p1, [Ls2/q;

    return-object p0

    :pswitch_5
    new-array p0, p1, [Ls2/h;

    return-object p0

    :pswitch_6
    new-array p0, p1, [Ls2/f;

    return-object p0

    :pswitch_7
    new-array p0, p1, [Ls2/d;

    return-object p0

    :pswitch_8
    new-array p0, p1, [Ls2/c;

    return-object p0

    :pswitch_9
    new-array p0, p1, [Landroidx/picker/widget/y1;

    return-object p0

    :pswitch_a
    new-array p0, p1, [Landroidx/picker/widget/m0;

    return-object p0

    :pswitch_b
    new-array p0, p1, [Ln2/c;

    return-object p0

    :pswitch_c
    new-array p0, p1, [Landroidx/fragment/app/d1;

    return-object p0

    :pswitch_d
    new-array p0, p1, [Landroidx/fragment/app/z0;

    return-object p0

    :pswitch_e
    new-array p0, p1, [Landroidx/fragment/app/u0;

    return-object p0

    :pswitch_f
    new-array p0, p1, [Landroidx/fragment/app/c;

    return-object p0

    :pswitch_10
    new-array p0, p1, [Landroidx/fragment/app/b;

    return-object p0

    :pswitch_11
    new-array p0, p1, [Lc1/m;

    return-object p0

    :pswitch_12
    new-array p0, p1, [Landroidx/appcompat/widget/y3;

    return-object p0

    :pswitch_13
    new-array p0, p1, [Landroidx/appcompat/widget/t3;

    return-object p0

    :pswitch_14
    new-array p0, p1, [Landroidx/appcompat/widget/k3;

    return-object p0

    :pswitch_15
    new-array p0, p1, [Landroidx/appcompat/widget/m0;

    return-object p0

    :pswitch_16
    new-array p0, p1, [Landroidx/activity/result/k;

    return-object p0

    :pswitch_17
    new-array p0, p1, [Landroidx/activity/result/a;

    return-object p0

    :pswitch_18
    new-array p0, p1, [La/c;

    return-object p0

    :pswitch_19
    new-array p0, p1, [Landroid/support/v4/media/RatingCompat;

    return-object p0

    :pswitch_1a
    new-array p0, p1, [Landroid/support/v4/media/MediaMetadataCompat;

    return-object p0

    :pswitch_1b
    new-array p0, p1, [Landroid/support/v4/media/MediaDescriptionCompat;

    return-object p0

    :pswitch_1c
    new-array p0, p1, [Landroid/support/v4/media/MediaBrowserCompat$MediaItem;

    return-object p0

    :goto_0
    new-array p0, p1, [Landroidx/recyclerview/widget/d3;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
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
