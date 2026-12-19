.class public final Ldn/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/j;


# instance fields
.field public final a:Ljava/lang/CharSequence;

.field public final b:I

.field public final c:I

.field public final d:Lum/e;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;IILdn/m;)V
    .locals 1

    const-string v0, "input"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldn/c;->a:Ljava/lang/CharSequence;

    iput p2, p0, Ldn/c;->b:I

    iput p3, p0, Ldn/c;->c:I

    iput-object p4, p0, Ldn/c;->d:Lum/e;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, Ldn/b;

    invoke-direct {v0, p0}, Ldn/b;-><init>(Ldn/c;)V

    return-object v0
.end method
