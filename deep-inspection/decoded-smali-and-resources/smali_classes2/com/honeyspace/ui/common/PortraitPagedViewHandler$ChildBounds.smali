.class public final Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/PortraitPagedViewHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ChildBounds"
.end annotation


# instance fields
.field private final childPrimaryEnd:I

.field private final childSecondaryEnd:I

.field private final primaryDimension:I

.field private final secondaryDimension:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->primaryDimension:I

    iput p2, p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->secondaryDimension:I

    iput p3, p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->childPrimaryEnd:I

    iput p4, p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->childSecondaryEnd:I

    return-void
.end method


# virtual methods
.method public final getChildPrimaryEnd()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->childPrimaryEnd:I

    return p0
.end method

.method public final getChildSecondaryEnd()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->childSecondaryEnd:I

    return p0
.end method

.method public final getPrimaryDimension()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->primaryDimension:I

    return p0
.end method

.method public final getSecondaryDimension()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->secondaryDimension:I

    return p0
.end method
