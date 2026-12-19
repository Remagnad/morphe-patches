.class public interface abstract Lcom/honeyspace/sdk/source/ShortcutDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;
    }
.end annotation


# static fields
.field public static final ALL:I = 0xb

.field public static final Companion:Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;

.field public static final MAX_SHORTCUTS:I = 0x4

.field public static final NUM_DYNAMIC:I = 0x2

.field public static final PIN:I = 0x2

.field public static final PUBLISHED:I = 0x9


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/ShortcutDataSource;->Companion:Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;

    return-void
.end method


# virtual methods
.method public abstract addShortcutInfo(Landroid/content/pm/ShortcutInfo;)V
.end method

.method public abstract getPendingShortcutInfo()Landroid/content/pm/ShortcutInfo;
.end method

.method public abstract getShortcutIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/Bitmap;
.end method

.method public abstract getShortcutInfo(Lcom/honeyspace/sdk/source/entity/ShortcutKey;)Landroid/content/pm/ShortcutInfo;
.end method

.method public abstract getShortcutList(Ljava/lang/String;Landroid/os/UserHandle;ILjava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;"
        }
    .end annotation
.end method

.method public abstract removeShortcutInfo(Landroid/os/UserHandle;)V
.end method

.method public abstract setPendingShortcutInfo(Landroid/content/pm/ShortcutInfo;)V
.end method

.method public abstract updateShortcutList(Ljava/lang/String;Landroid/os/UserHandle;)V
.end method

.method public abstract updateShortcutListByUser(Landroid/os/UserHandle;)V
.end method
