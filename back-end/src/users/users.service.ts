import { Injectable } from '@nestjs/common';
import { User } from './user.entity';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { CreateUserInput } from './dto/create-user.input';
import * as bcrypt from 'bcrypt';

@Injectable()
export class UsersService {
    constructor(@InjectRepository(User) private usersRepository: Repository<User>) {}

    async findAll(): Promise<User[]> {
        return this.usersRepository.find()
    }

    async findByEmail(email:string): Promise<User | null> {
        return this.usersRepository.findOne({where: {email}})
    }

    async createUser(input: CreateUserInput): Promise<User> {
        const hash = await bcrypt.hash(input.password, 10);
        const user = this.usersRepository.create({
            email: input.email,
            password: hash,
            name: input.name,
        })

        return this.usersRepository.save(user);
    }

    async validateUser(email: string, password: string): Promise<User | null> {
        const user = await this.findByEmail(email);

        if(!user) return null

        const senhaCorreta = await bcrypt.compare(password, user.password);

        if (!senhaCorreta) return null;

        return user;
    }
}
