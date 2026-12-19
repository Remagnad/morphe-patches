.class public final Lk6/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final e:Lw6/a;


# instance fields
.field public final a:Lw6/c;

.field public final b:Lw6/c;

.field public final c:Lw6/c;

.field public final d:Lw6/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lw6/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    sput-object v0, Lk6/d;->e:Lw6/a;

    return-void
.end method

.method public constructor <init>(Lw6/c;Lw6/c;Lw6/c;Lw6/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk6/d;->a:Lw6/c;

    iput-object p3, p0, Lk6/d;->b:Lw6/c;

    iput-object p4, p0, Lk6/d;->c:Lw6/c;

    iput-object p2, p0, Lk6/d;->d:Lw6/c;

    return-void
.end method
