.class public final Lik/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Lik/e;

.field public static final c:Ljava/util/Set;


# instance fields
.field public final a:Lik/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lik/e;

    invoke-direct {v0}, Lik/e;-><init>()V

    sput-object v0, Lik/e;->b:Lik/e;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lik/e;->c:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lik/d;

    invoke-direct {v0}, Lik/d;-><init>()V

    iput-object v0, p0, Lik/e;->a:Lik/d;

    return-void
.end method
