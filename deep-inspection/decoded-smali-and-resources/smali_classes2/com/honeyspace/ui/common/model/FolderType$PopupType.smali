.class public final Lcom/honeyspace/ui/common/model/FolderType$PopupType;
.super Lcom/honeyspace/ui/common/model/FolderType;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/model/FolderType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PopupType"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/model/FolderType$PopupType;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/model/FolderType$PopupType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/model/FolderType;-><init>(Lkotlin/jvm/internal/f;)V

    return-void
.end method
