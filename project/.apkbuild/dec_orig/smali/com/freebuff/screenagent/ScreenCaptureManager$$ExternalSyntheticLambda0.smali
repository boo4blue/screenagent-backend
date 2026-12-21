.class public final synthetic Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/ScreenCaptureManager;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/ScreenCaptureManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda0;->f$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    return-void
.end method


# virtual methods
.method public final onImageAvailable(Landroid/media/ImageReader;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda0;->f$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/ScreenCaptureManager;->lambda$createVirtualDisplay$0$com-freebuff-screenagent-ScreenCaptureManager(Landroid/media/ImageReader;)V

    return-void
.end method
