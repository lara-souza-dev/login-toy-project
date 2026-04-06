import { Args, Mutation, Query } from '@nestjs/graphql';
import { Resolver } from '@nestjs/graphql';
import { User } from './user.entity';
import { UsersService } from './users.service';
import { CreateUserInput } from './dto/create-user.input';
import { LoginInput } from './dto/login.input';

@Resolver( () => User)
export class UsersResolver {
    constructor(private usersService: UsersService){}

    @Query(() => [User])
    async users(): Promise<User[]> {
        return this.usersService.findAll();
    }

    @Query(() => User, { nullable: true })
        async userByEmail(@Args('email') email: string): Promise<User | null> {
        return this.usersService.findByEmail(email);
    }

    @Mutation(() => User)
    async createUser(
        @Args('input') input: CreateUserInput,
    ): Promise<User> {
        return this.usersService.createUser(input);
    }

    @Mutation(() => Boolean)
    async login(
        @Args('input') input: LoginInput,
    ): Promise<boolean> {
        const user = await this.usersService.validateUser(input.email, input.password)

        if(user !== null) {
            return true;
        }else{
            return false;
        }
    }
}
