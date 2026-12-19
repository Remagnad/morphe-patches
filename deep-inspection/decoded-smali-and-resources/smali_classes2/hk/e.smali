.class public final Lhk/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static l:Lhk/e;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:Z

.field public h:Z

.field public i:Ljava/util/Locale;

.field public j:I

.field public k:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lhk/e;
    .locals 1

    sget-object v0, Lhk/e;->l:Lhk/e;

    if-nez v0, :cond_0

    new-instance v0, Lhk/e;

    invoke-direct {v0}, Lhk/e;-><init>()V

    sput-object v0, Lhk/e;->l:Lhk/e;

    :cond_0
    sget-object v0, Lhk/e;->l:Lhk/e;

    return-object v0
.end method
