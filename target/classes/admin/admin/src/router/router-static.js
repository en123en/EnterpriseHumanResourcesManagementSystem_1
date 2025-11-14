import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
    import puguan from '@/views/modules/puguan/list'
    import yuangong from '@/views/modules/yuangong/list'
    import qingjiashenqing from '@/views/modules/qingjiashenqing/list'
    import wenjianfenlei from '@/views/modules/wenjianfenlei/list'
    import jiangchengxinxi from '@/views/modules/jiangchengxinxi/list'
    import yuangongkaohe from '@/views/modules/yuangongkaohe/list'
    import wenjianxinxi from '@/views/modules/wenjianxinxi/list'
    import gongzixinxi from '@/views/modules/gongzixinxi/list'
    import dakadengji from '@/views/modules/dakadengji/list'
    import renshidiaodong from '@/views/modules/renshidiaodong/list'
    import bumen from '@/views/modules/bumen/list'
    import yuangongdangan from '@/views/modules/yuangongdangan/list'
    import zhiwei from '@/views/modules/zhiwei/list'
    import kaoqinxinxi from '@/views/modules/kaoqinxinxi/list'


//2.配置路由   注意：名字
export const routes = [{
    path: '/',
    name: '系统首页',
    component: Index,
    children: [{
      // 这里不设置值，是把main作为默认页面
      path: '/',
      name: '系统首页',
      component: Home,
      meta: {icon:'', title:'center', affix: true}
    }, {
      path: '/updatePassword',
      name: '修改密码',
      component: UpdatePassword,
      meta: {icon:'', title:'updatePassword'}
    }, {
      path: '/pay',
      name: '支付',
      component: pay,
      meta: {icon:'', title:'pay'}
    }, {
      path: '/center',
      name: '个人信息',
      component: center,
      meta: {icon:'', title:'center'}
    }
      ,{
	path: '/puguan',
        name: '普管',
        component: puguan
      }
      ,{
	path: '/yuangong',
        name: '员工',
        component: yuangong
      }
      ,{
	path: '/qingjiashenqing',
        name: '请假申请',
        component: qingjiashenqing
      }
      ,{
	path: '/wenjianfenlei',
        name: '文件分类',
        component: wenjianfenlei
      }
      ,{
	path: '/jiangchengxinxi',
        name: '奖惩信息',
        component: jiangchengxinxi
      }
      ,{
	path: '/yuangongkaohe',
        name: '员工考核',
        component: yuangongkaohe
      }
      ,{
	path: '/wenjianxinxi',
        name: '文件信息',
        component: wenjianxinxi
      }
      ,{
	path: '/gongzixinxi',
        name: '工资信息',
        component: gongzixinxi
      }
      ,{
	path: '/dakadengji',
        name: '打卡登记',
        component: dakadengji
      }
      ,{
	path: '/renshidiaodong',
        name: '人事调动',
        component: renshidiaodong
      }
      ,{
	path: '/bumen',
        name: '部门',
        component: bumen
      }
      ,{
	path: '/yuangongdangan',
        name: '员工档案',
        component: yuangongdangan
      }
      ,{
	path: '/zhiwei',
        name: '职位',
        component: zhiwei
      }
      ,{
	path: '/kaoqinxinxi',
        name: '考勤信息',
        component: kaoqinxinxi
      }
    ]
  },
  {
    path: '/login',
    name: 'login',
    component: Login,
    meta: {icon:'', title:'login'}
  },
  {
    path: '/register',
    name: 'register',
    component: register,
    meta: {icon:'', title:'register'}
  },
  {
    path: '*',
    component: NotFound
  }
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
  mode: 'hash',
  /*hash模式改为history*/
  routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
   return originalPush.call(this, location).catch(err => err)
}
export default router;
