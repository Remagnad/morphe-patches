.class public final Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/TaskbarEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/TaskbarEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OnSystemBarAttributesChanged"
.end annotation


# instance fields
.field private final behavior:I

.field private final displayId:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->displayId:I

    iput p2, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->behavior:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;IIILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->displayId:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->behavior:I

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->copy(II)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->displayId:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->behavior:I

    return p0
.end method

.method public final copy(II)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;-><init>(II)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->displayId:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->displayId:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->behavior:I

    iget p1, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->behavior:I

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getBehavior()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->behavior:I

    return p0
.end method

.method public final getDisplayId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->displayId:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->displayId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->behavior:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->displayId:I

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->behavior:I

    const-string v1, "OnSystemBarAttributesChanged(displayId="

    const-string v2, ", behavior="

    const-string v3, ")"

    invoke-static {v1, v0, v2, p0, v3}, Landroid/support/v4/media/e;->n(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
