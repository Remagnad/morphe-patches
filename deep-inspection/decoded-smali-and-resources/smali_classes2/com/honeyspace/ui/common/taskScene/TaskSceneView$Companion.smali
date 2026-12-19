.class public final Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/taskScene/TaskSceneView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getCOLOR_FILTER()Landroid/util/Property;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Property<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneView;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->access$getCOLOR_FILTER$cp()Landroid/util/Property;

    move-result-object p0

    return-object p0
.end method
