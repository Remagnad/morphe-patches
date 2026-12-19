.class public final Lcom/honeyspace/sdk/source/entity/FolderOption;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/FolderOption$Companion;
    }
.end annotation


# static fields
.field public static final CONTAINER_APPLIST:I = 0x1

.field public static final CONTAINER_DEX_DOCKED:I = 0x7

.field public static final CONTAINER_EDGE:I = 0x6

.field public static final CONTAINER_HOTSEAT:I = 0x2

.field public static final CONTAINER_INVALID:I = -0x1

.field public static final CONTAINER_OVERLAY_APPS:I = 0x3

.field public static final CONTAINER_OVERLAY_APPS_EDGE:I = 0x4

.field public static final CONTAINER_TASKBAR:I = 0x5

.field public static final CONTAINER_WORKSPACE:I

.field public static final Companion:Lcom/honeyspace/sdk/source/entity/FolderOption$Companion;


# instance fields
.field private final attachedContainer:I

.field private final createForWallpaperPreview:Z

.field private final createInBackgroundThread:Z

.field private final dirtyPackage:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final item:Lcom/honeyspace/sdk/source/entity/FolderItem;

.field private final preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

.field private final state:Lcom/honeyspace/sdk/HoneyState;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/sdk/source/entity/FolderOption$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/source/entity/FolderOption$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/FolderOption;->Companion:Lcom/honeyspace/sdk/source/entity/FolderOption$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            "Lcom/honeyspace/sdk/HoneyState;",
            "Lcom/honeyspace/sdk/source/action/FolderPreClickListener;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;ZZ)V"
        }
    .end annotation

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preClickListener"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dirtyPackage"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->item:Lcom/honeyspace/sdk/source/entity/FolderItem;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->state:Lcom/honeyspace/sdk/HoneyState;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    .line 5
    iput p4, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->attachedContainer:I

    .line 6
    iput-object p5, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->dirtyPackage:Ljava/util/Set;

    .line 7
    iput-boolean p6, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createInBackgroundThread:Z

    .line 8
    iput-boolean p7, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createForWallpaperPreview:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZILkotlin/jvm/internal/f;)V
    .locals 9

    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_0

    .line 9
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    move-object v6, v0

    goto :goto_0

    :cond_0
    move-object v6, p5

    :goto_0
    and-int/lit8 v0, p8, 0x20

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move v7, v1

    goto :goto_1

    :cond_1
    move v7, p6

    :goto_1
    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_2

    move v8, v1

    goto :goto_2

    :cond_2
    move/from16 v8, p7

    :goto_2
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 10
    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/sdk/source/entity/FolderOption;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/FolderOption;Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderOption;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->item:Lcom/honeyspace/sdk/source/entity/FolderItem;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->state:Lcom/honeyspace/sdk/HoneyState;

    :cond_1
    move-object p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->attachedContainer:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->dirtyPackage:Ljava/util/Set;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createInBackgroundThread:Z

    :cond_5
    move v3, p6

    and-int/lit8 p2, p8, 0x40

    if-eqz p2, :cond_6

    iget-boolean p7, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createForWallpaperPreview:Z

    :cond_6
    move v4, p7

    move-object p2, p0

    move-object p3, p1

    move-object p4, p9

    move-object p5, v0

    move p6, v1

    move-object p7, v2

    move p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/honeyspace/sdk/source/entity/FolderOption;->copy(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZ)Lcom/honeyspace/sdk/source/entity/FolderOption;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/source/entity/FolderItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->item:Lcom/honeyspace/sdk/source/entity/FolderItem;

    return-object p0
.end method

.method public final component2()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->state:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public final component3()Lcom/honeyspace/sdk/source/action/FolderPreClickListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    return-object p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->attachedContainer:I

    return p0
.end method

.method public final component5()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->dirtyPackage:Ljava/util/Set;

    return-object p0
.end method

.method public final component6()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createInBackgroundThread:Z

    return p0
.end method

.method public final component7()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createForWallpaperPreview:Z

    return p0
.end method

.method public final copy(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZ)Lcom/honeyspace/sdk/source/entity/FolderOption;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            "Lcom/honeyspace/sdk/HoneyState;",
            "Lcom/honeyspace/sdk/source/action/FolderPreClickListener;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;ZZ)",
            "Lcom/honeyspace/sdk/source/entity/FolderOption;"
        }
    .end annotation

    const-string p0, "item"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "state"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "preClickListener"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "dirtyPackage"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/FolderOption;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/FolderOption;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderOption;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->item:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderOption;->item:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->state:Lcom/honeyspace/sdk/HoneyState;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderOption;->state:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderOption;->preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->attachedContainer:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/FolderOption;->attachedContainer:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->dirtyPackage:Ljava/util/Set;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderOption;->dirtyPackage:Ljava/util/Set;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createInBackgroundThread:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/FolderOption;->createInBackgroundThread:Z

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createForWallpaperPreview:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/FolderOption;->createForWallpaperPreview:Z

    if-eq p0, p1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getAttachedContainer()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->attachedContainer:I

    return p0
.end method

.method public final getCreateForWallpaperPreview()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createForWallpaperPreview:Z

    return p0
.end method

.method public final getCreateInBackgroundThread()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createInBackgroundThread:Z

    return p0
.end method

.method public final getDirtyPackage()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->dirtyPackage:Ljava/util/Set;

    return-object p0
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/FolderItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->item:Lcom/honeyspace/sdk/source/entity/FolderItem;

    return-object p0
.end method

.method public final getPreClickListener()Lcom/honeyspace/sdk/source/action/FolderPreClickListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    return-object p0
.end method

.method public final getState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->state:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->item:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->state:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->attachedContainer:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->dirtyPackage:Ljava/util/Set;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createInBackgroundThread:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    :cond_0
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createForWallpaperPreview:Z

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v2, p0

    :goto_0
    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->item:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->state:Lcom/honeyspace/sdk/HoneyState;

    iget-object v2, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->preClickListener:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    iget v3, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->attachedContainer:I

    iget-object v4, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->dirtyPackage:Ljava/util/Set;

    iget-boolean v5, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createInBackgroundThread:Z

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderOption;->createForWallpaperPreview:Z

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "FolderOption(item="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", state="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", preClickListener="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", attachedContainer="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", dirtyPackage="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", createInBackgroundThread="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", createForWallpaperPreview="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v6, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
