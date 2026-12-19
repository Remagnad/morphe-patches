.class public final Lcom/honeyspace/sdk/source/PackageSource$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/PackageSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/source/PackageSource$Companion;

.field public static final PROFILE_UNLOCKED:Ljava/lang/String; = "PROFILE_UNLOCKED"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/PackageSource$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/PackageSource$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/PackageSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/PackageSource$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
