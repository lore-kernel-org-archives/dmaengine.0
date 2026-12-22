Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971473;
	b=sZVF8FEhbJdMWEflxkokjsM1+sWtplNaQ144KOUmtGVpnsv4Nge2oBNPePi7tchaBBsh
	 be8hThhHnBAx8EcuF8ZMj7Vm4PK8actZUeEb4pPBPeLdK++HHfh35MtPN/XlGMxuvqJFp
	 aehwZ2oaPgp1yn2ZTUVkhFTdrIj/axExgV/kJ+8Hj3CN5nMo1S5dXO6HwgSj33axe5Oq3
	 HUZLdK7RzPmiB50Vv4oEFuOiyeia/rFkH4F+6TWIBdHQcE/u/tlytXoHkAow15vtI3+j7
	 YNYyNZ5xvH8NiweyADvEZYKEp3+X5chTlUd19+xrmdgHdvp87VvJakPEQTCYseHegzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971473;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=h7XjpMDi0AojynLXEdUg9Rs/NkLtuuayxmQF2rgMlMM=;
	b=FWhgJ0SbktvsZvN/4QsfhPMaF2C8Zaro/fZrfwV4ZTv5GvM4v9449q3e9e2XpZbDUdVI
	 2C8jL/yR4teCqfXBNudlu7Vb3cQpC4KmA3hdHSjgmi+IhwxmcRq0o84OvQamaM+FGmp6n
	 iHft5kAjs6fiRPpHy1EVGhOySYFLjO3b9rwCWIupeFvLnDeNjWvc4XkYeqr2hMoxWMXJD
	 vUFjL1Ze4cKpp/0sgEHHlYLFwHSeS0h4DhaBo7IzA5Prbb1E+k0vSxwO+hes6UcsP6c6Z
	 V9/MDIo6yOUH7iTm+Taj4oCksuprsHblxNECK4jnp+IC+4++RmDJT5cramQW8MmXUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTXOBcRl;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213F4606A31A;
	Tue, 22 Dec 2026 20:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTXOBcRl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797971473; x=1829507473;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=h7XjpMDi0AojynLXEdUg9Rs/NkLtuuayxmQF2rgMlMM=;
  b=TTXOBcRl3lUIb4SEeOOl8hQjGl5KltsJ3vfnXGaynB12QwQ81I9n9kla
   2ufXYefVVeYmo/1cNch/s4LNGXQwbGZ49rPRua8EnFc6AlJd5/Ogw2Mr7
   wXm+wpfgRr4neR9L6leO59FYQnHBo6u0ghcFoMmYRAbsQ+S17ImE12YqZ
   flJaoj0s4pkOBBLE6Te4Dk4JYMmxzvcUEFQO8iDmiCtx9QyZIUFqZdX3I
   XIuDGFoaNuNipc7qWP2/IYNWvDT4IrbJglwOb/BxFengDma43lLDAJObp
   y/WpAYSXiBuN+6PFtjVuiW+6adnvcR5OAicGuBQNwyI59c00LmKSSnA/K
   g==;
X-CSE-ConnectionGUID: 1iLDl88TTCWWCTYDjBqDyw==
X-CSE-MsgGUID: XRTQTrmjRfK7qgsk7ewKdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7061900"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7061900"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 12:31:13 -0800
X-CSE-ConnectionGUID: pToLdiStQmuY1OxVJO+RIQ==
X-CSE-MsgGUID: 17uktGAvTHq3Ldc1vWx/JA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19150747"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.118])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 12:31:11 -0800
Date: Tue, 22 Dec 2026 22:31:08 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Hyeonseok Seong <gustjr7297@gmail.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, djbw@kernel.org,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: dmatest: Fix rate calculation for long
 runtimes
Message-ID: <ayreDP3vFmQEy9x_@ashevche-desk.local>
References: <20261222165213.534173-1-gustjr7297@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222165213.534173-1-gustjr7297@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 04:52:13PM +0000, Hyeonseok Seong wrote:
> When runtime exceeds UINT_MAX microseconds, dmatest_persec()
> halves the runtime while doubling the numerator, inflating the
> calculated rate by approximately a factor of four per iteration.
> 
> For example, 4300000 tests over 4300000000 microseconds are
> reported as 4000 IOPS instead of 1000 IOPS.
> 
> Remove the scaling loop and use div64_u64() with the original
> 64-bit runtime. The fixed-point numerator fits in u64 for all
> possible unsigned int values.
> 
> The calculation is performed only when reporting the test
> summary, rather than for each DMA transfer.
> 
> Verified the arithmetic with 14 userspace test cases and
> compiled dmatest.o for both arm64 and arm. No DMA hardware
> runtime testing was performed.

> Fixes: 86727443a04f ("dmatest: add basic performance metrics")
> 

No blank lines in the tag block.

> Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
> ---

...

> @@ -20,6 +20,7 @@
>  #include <linux/random.h>
>  #include <linux/slab.h>
>  #include <linux/wait.h>

> +#include <linux/math64.h>

Please, keep the new inclusion ordered.

-- 
With Best Regards,
Andy Shevchenko


