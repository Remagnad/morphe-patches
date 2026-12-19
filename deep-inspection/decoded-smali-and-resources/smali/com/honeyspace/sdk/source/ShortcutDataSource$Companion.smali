.class public final Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/ShortcutDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;

.field public static final ALL:I = 0xb

.field public static final MAX_SHORTCUTS:I = 0x4

.field public static final NUM_DYNAMIC:I = 0x2

.field public static final PIN:I = 0x2

.field public static final PUBLISHED:I = 0x9


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/ShortcutDataSource$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
