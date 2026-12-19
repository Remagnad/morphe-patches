.class public final Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;
.super Lcom/samsung/android/gtscell/data/result/GtsItemResult;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/gtscell/data/result/GtsItemResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Warning"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning$CREATOR;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning$CREATOR;


# instance fields
.field private final itemKey:Ljava/lang/String;

.field private final message:Ljava/lang/String;

.field private pendingIntent:Landroid/app/PendingIntent;

.field private final reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning$CREATOR;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning$CREATOR;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->CREATOR:Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning$CREATOR;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 5

    .line 6
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "parcel.readString()!!"

    invoke-static {v0, v2}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    sget-object v2, Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;->Companion:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason$Companion;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason$Companion;->toEnum(Ljava/lang/String;)Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    move-result-object v2

    .line 8
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 9
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_0

    sget-object v1, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Landroid/app/PendingIntent;

    .line 10
    :cond_0
    invoke-direct {p0, v0, v2, v3, v1}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;)V

    return-void

    .line 11
    :cond_1
    invoke-static {}, Lgi/k;->X()V

    throw v1
.end method

.method public synthetic constructor <init>(Landroid/os/Parcel;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 3
    invoke-direct {p0, p1}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;)V
    .locals 7

    .line 1
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;)V
    .locals 7

    .line 2
    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;)V
    .locals 1

    const-string v0, "itemKey"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 5
    invoke-direct {p0, v0}, Lcom/samsung/android/gtscell/data/result/GtsItemResult;-><init>(Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->itemKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    iput-object p3, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    iput-object p4, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;ILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move-object p4, v0

    .line 4
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;ILjava/lang/Object;)Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->getItemKey()Ljava/lang/String;

    move-result-object p1

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->copy(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;)Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->getItemKey()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final component2()Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Landroid/app/PendingIntent;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;)Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;
    .locals 0

    const-string p0, "itemKey"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "reason"

    invoke-static {p2, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;Ljava/lang/String;Landroid/app/PendingIntent;)V

    return-object p0
.end method

.method public describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-eq p0, p1, :cond_1

    instance-of v0, p1, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->getItemKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->getItemKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    iget-object v1, p1, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    iget-object v1, p1, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    iget-object p1, p1, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public getItemKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->itemKey:Ljava/lang/String;

    return-object p0
.end method

.method public final getMessage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    return-object p0
.end method

.method public final getPendingIntent()Landroid/app/PendingIntent;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    return-object p0
.end method

.method public final getReason()Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->getItemKey()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_3
    add-int/2addr v0, v1

    return v0
.end method

.method public final setPendingIntent(Landroid/app/PendingIntent;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Warning(itemKey="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->getItemKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", message="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", pendingIntent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    const-string p2, "parcel"

    invoke-static {p1, p2}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->getItemKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->reason:Lcom/samsung/android/gtscell/data/result/GtsItemResult$WarningReason;

    invoke-virtual {p2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->message:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Warning;->pendingIntent:Landroid/app/PendingIntent;

    const/4 p2, 0x0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p0, p1, p2}, Landroid/app/PendingIntent;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_0
    return-void
.end method
