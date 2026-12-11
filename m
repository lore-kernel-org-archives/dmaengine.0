Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024408;
	b=QVM/bDkLE5LiJXloNtc/jIinK+GWwgNal6iI5AMBIzd1cJ9Eq/mubPJY/6hwL8+W4ngW
	 sKCqfn6EIG5X9+QZozpfcP1rIJ+iUzle+lfpeivqmZEL0NE633+ltzKhvg7Q5HMJ8Sfl1
	 ECSw9t2/p6Kx8nixMNSIL5IqSpUB7bBYZkiNz69GIy24dFF3uzhflOSi1eQY6ONsVi2XK
	 tj7MLKrwh4obEvmpPHO4Z6hzW/uJaicskUBH3bMa/dPCbnzsg7MsIsH86wUnxbd6Zr8jc
	 54+GIyTPnb+JlU60D+Wak0hpOzs8vlrAOOw+UqxdKDbOhPYWcgXi1q9kXGIo/3LROxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w4jypq9i2a/6H6Xn9ZtOPuyMPij1CycDwEkMAbJ7rsE=;
	b=aS0MNb99xlKmR9XXg0HayJs2wGLitlGZq9EJ8ks/mF3s7DqGkOA2kp8RWcIpxZUDYnea
	 KKNAoAGlyZ86dDq+mY/OgbroXD1BHjEW7HLsqKxM35G0TniJsSyoQd3j7jWwFrrILFfjp
	 6xSdhoe+eEGL+VwCYrYsuIVK3qZ8MernC+lRkLhFOw5nBbtllwFdE7+tTMd2qc2FYnC2N
	 0G78E/0w5gAnQ119j2kixLwpIYe5ysctfpeAIEMIx9gv19k3+7/d4ewxRXaxS/Fxt2KTt
	 susr7TikvXcUY+WWgSZRI6mjZR0DvaC0xcgprhyJ2ZlNgmuuK/HAuYIbsQSY64flULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzlEuR6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD04606A339;
	Fri, 11 Dec 2026 21:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzlEuR6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094021F01563;
	Fri, 11 Dec 2026 21:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024408;
	bh=w4jypq9i2a/6H6Xn9ZtOPuyMPij1CycDwEkMAbJ7rsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YzlEuR6vy2poE+Nj4JPlb0maJ6M0NYyFC8qFMErdT3nWX40XrPaf8qhO7JICVxILM
	 YbsjOzv2I37hbuWGxsnZvg95GL5GgdhVtN8MmMv7nBZFaAZq/YS3U4dQ/ZeOgm/rUW
	 yczDkj5DhDN+fL6+mYWJXnekX/UK3F5teccZSRVhdrqC0NtOQwOAqluWPKQQZyqDsB
	 euABQDbiAo8zf0Hazxa7VXRre4pU1KE92aU1UpbakSHGqenvPw6lnzu0BNttO2l2i8
	 AA8rhdCALf8PceIrqpQDxKSpKGOnsIUkDtB2rmiEA5mrI/9AL4L3tICqGqIZdxZ6JY
	 MYxu39XXdu8vw==
Message-ID: <sashiko-outbox-264632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/14] net: ipa: add support for IPA v2.x in the
 driver's QMI interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-9-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-9-262afa3b27bc@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:26:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: ipa: missing mem->offset in req.zip_tbl_info.end
- [Medium] net: ipa: unsynchronized QMI handshake state in
  ipa_qmi_signal_uc_loaded()
- [Medium] net: ipa: missing cancel_work_sync() in ipa_qmi_setup() error
  path
--

commit aabcd876303acdf068ffd59fff95548da2994f15
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x in the driver's QMI interface

This commit reports the IPA_MEM_ZIP compression table region in the
INIT_DRIVER QMI request and adds ipa_qmi_signal_uc_loaded() so IPA v2.x
can mark the microcontroller ready from its INIT_COMPLETED interrupt.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index cd2320026fec3..3a28c0cf691da 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -735,7 +735,12 @@ init_modem_driver_req(struct ipa_qmi *ipa_qmi)
>  			req.hdr_proc_ctx_tbl_info.start + mem->size - 1;
>  	}
> =20
> -	/* Nothing to report for the compression table (zip_tbl_info) */
> +	mem =3D ipa_mem_find(ipa, IPA_MEM_ZIP);
> +	if (mem && mem->size) {
> +		req.zip_tbl_info_valid =3D 1;
> +		req.zip_tbl_info.start =3D ipa->mem_offset + mem->offset;
> +		req.zip_tbl_info.end =3D ipa->mem_offset + mem->size - 1;
> +	}

[Severity: High]
Should req.zip_tbl_info.end be req.zip_tbl_info.start + mem->size - 1
instead of ipa->mem_offset + mem->size - 1?

Omitting mem->offset produces an inverted range (end < start) on IPA
v2.6L, where IPA_MEM_ZIP has offset 0x0510 and size 0x0200.  The modem
either rejects driver initialization or underflows the region size and
corrupts adjacent IPA shared memory.

[ ... ]

> @@ -935,6 +940,22 @@ int ipa_qmi_setup(struct ipa *ipa)
>  	return ret;
>  }

[Severity: Medium]
Can the error path in ipa_qmi_setup() leave ipa_qmi->init_driver_work
running after struct ipa is freed?

Since commit "net: ipa: add support for IPA v2.x commands and table init"
reordered ipa_qmi_setup() to call qmi_add_lookup() before setting up
server_handle, QRTR can invoke ipa_client_new_server() and schedule
init_driver_work before server_handle setup fails:

CPU0                                CPU1
ipa_qmi_setup()
  qmi_add_lookup(&client_handle)
                                    ipa_client_new_server()
                                      schedule_work(&init_driver_work)
  qmi_add_server(&server_handle)
    (fails)
  qmi_handle_release(&client_handle)
  memset(&client_handle, 0, ...)
ipa_probe()
  kfree(ipa)
                                    ipa_client_init_driver_work()
                                      qmi_txn_init(&client_handle, ...)
                                        <-- use-after-free

qmi_handle_release() drains client_handle.wq, not system_wq, so the
error path needs cancel_work_sync(&ipa_qmi->init_driver_work).

> =20
> +/* With IPA v2.x the modem is not required to send a DRIVER_INIT_COMPLETE
> + * request to the AP.  We start operation as soon as the
> + * IPA_UC_RESPONSE_INIT_COMPLETED interrupt is triggered.
> + */
> +void ipa_qmi_signal_uc_loaded(struct ipa *ipa)
> +{
> +	struct ipa_qmi *ipa_qmi =3D &ipa->qmi;
> +
> +	/* This is needed only on IPA v2.x */
> +	if (ipa->version > IPA_VERSION_2_6L)
> +		return;
> +
> +	ipa_qmi->uc_ready =3D true;
> +	ipa_qmi_ready(ipa_qmi);
> +}

[Severity: Medium]
Can calling ipa_qmi_signal_uc_loaded() from ipa_isr_thread race with the
QMI workqueues on the handshake flags in struct ipa_qmi?

Previously, ipa_server_driver_init_complete(),
ipa_server_indication_register(), and ipa_server_bye() were all
serialized on server_handle.wq, which qmi_handle_init() creates as an
ordered workqueue.  Moving uc_ready =3D true and ipa_qmi_ready() to the
IPA threaded IRQ handler runs them concurrently with server_handle.wq
and system_wq without locking or memory barriers.

On weakly ordered ARM64 SoCs, store-load reordering between the one-shot
initial boot callbacks can permanently stall modem bringup:

CPU0 (ipa_isr_thread)               CPU1 (system_wq)
ipa_qmi_signal_uc_loaded()          ipa_client_init_driver_work()
  ipa_qmi->uc_ready =3D true            ipa_qmi->modem_ready =3D true
  ipa_qmi_ready()                     ipa_qmi_ready()
    reads modem_ready =3D=3D false          reads uc_ready =3D=3D false
    returns early                       returns early  <-- bringup stalls

Because no subsequent modem event arrives, IPA_QMI_INIT_COMPLETE is
never sent and ipa_modem_start() is never called.

ipa_qmi_signal_uc_loaded() can also race with ipa_server_bye() on
server_handle.wq, sending IPA_QMI_INIT_COMPLETE to a zeroed modem_sq,
leaving a stale indication_sent =3D true across a modem SSR, or calling
ipa_modem_start() after the modem went down.  Concurrent callers can
also send duplicate IPA_QMI_INIT_COMPLETE indications.

Protecting the handshake flag transitions and snapshotting modem_sq
under a mutex before releasing it to send the indication or call
ipa_modem_start() would serialize these paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D9
