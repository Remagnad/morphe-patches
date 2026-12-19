.class public final Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;
.super Lcom/honeyspace/ui/common/drag/DropTarget;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/drag/DropTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HomeFolder"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/drag/DropTarget;-><init>(Lkotlin/jvm/internal/f;)V

    return-void
.end method
