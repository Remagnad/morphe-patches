.class public final Lcom/honeyspace/sdk/source/GamePackageSource$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/GamePackageSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/source/GamePackageSource$Companion;

.field public static final HIDDEN_OFF:I = 0x2

.field public static final HIDDEN_ON:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/GamePackageSource$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/GamePackageSource$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/GamePackageSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/GamePackageSource$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
