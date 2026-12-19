.class public final Ln1/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ln1/b;


# instance fields
.field public final a:Ljava/util/Set;

.field public final b:Ljava/util/LinkedHashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ln1/b;

    invoke-direct {v0}, Ln1/b;-><init>()V

    sput-object v0, Ln1/b;->c:Ln1/b;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Lnm/q;->e:Lnm/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ln1/b;->a:Ljava/util/Set;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ln1/b;->b:Ljava/util/LinkedHashMap;

    return-void
.end method
