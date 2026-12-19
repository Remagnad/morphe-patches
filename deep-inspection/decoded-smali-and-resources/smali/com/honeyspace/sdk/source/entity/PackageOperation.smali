.class public abstract Lcom/honeyspace/sdk/source/entity/PackageOperation;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;,
        Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;,
        Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;,
        Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;,
        Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;,
        Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;,
        Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;
    }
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
    invoke-direct {p0}, Lcom/honeyspace/sdk/source/entity/PackageOperation;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getUser()Landroid/os/UserHandle;
.end method
